import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucky_draw/services/settings_service.dart';
import 'package:lucky_draw/models/lottery_settings.dart';

class RealSettingsPage extends StatefulWidget {
  const RealSettingsPage({Key? key}) : super(key: key);

  @override
  State<RealSettingsPage> createState() => _RealSettingsPageState();
}

class _RealSettingsPageState extends State<RealSettingsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsService>(
      builder: (context, settingsService, child) {
        if (!settingsService.isInitialized) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        return Scaffold(
          backgroundColor: Colors.grey.shade50,
          appBar: _buildAppBar(),
          body: Column(
            children: [
              _buildHeader(),
              _buildTabBar(),
              Expanded(
                child: _buildTabBarView(settingsService),
              ),
              _buildBottomButtons(settingsService),
            ],
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text(
        '高级设置',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      backgroundColor: Colors.red.shade600,
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      actions: [
        IconButton(
          icon: const Icon(Icons.help_outline),
          onPressed: _showHelpDialog,
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.red.shade600,
            Colors.red.shade400,
          ],
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.tune,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  '概率控制设置',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '设置每个翻牌位置各数字的出现概率',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        labelColor: Colors.red.shade600,
        unselectedLabelColor: Colors.grey.shade600,
        indicatorColor: Colors.red.shade600,
        indicatorWeight: 3,
        tabs: List.generate(5, (index) {
          return Tab(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                '第${index + 1}张',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTabBarView(SettingsService settingsService) {
    return TabBarView(
      controller: _tabController,
      children: List.generate(5, (position) {
        return _buildPositionSettings(position + 1, settingsService);
      }),
    );
  }

  Widget _buildPositionSettings(int position, SettingsService settingsService) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue.shade200),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: Colors.blue.shade600,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '设置第${position}张翻开时各数字的出现概率',
                    style: TextStyle(
                      color: Colors.blue.shade800,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                int number = index + 1;
                int probability = settingsService.settings.getProbability(position, number);
                return _buildProbabilitySlider(
                  position,
                  number,
                  probability,
                  settingsService,
                );
              },
            ),
          ),
          _buildPositionSummary(position, settingsService),
        ],
      ),
    );
  }

  Widget _buildProbabilitySlider(
    int position,
    int number,
    int probability,
    SettingsService settingsService,
  ) {
    Color numberColor = _getNumberColor(number);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: numberColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    number.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${_getNumberText(number)} (${number})',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '概率: ${probability}%',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: probability == 0 
                    ? Colors.red.shade100 
                    : probability == 100 
                      ? Colors.green.shade100 
                      : Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  probability == 0 
                    ? '禁用' 
                    : probability == 100 
                      ? '必中' 
                      : '${probability}%',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: probability == 0 
                      ? Colors.red.shade700
                      : probability == 100 
                        ? Colors.green.shade700 
                        : Colors.orange.shade700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: numberColor,
              inactiveTrackColor: numberColor.withOpacity(0.3),
              thumbColor: numberColor,
              overlayColor: numberColor.withOpacity(0.2),
              valueIndicatorColor: numberColor,
            ),
            child: Slider(
              value: probability.toDouble(),
              min: 0,
              max: 100,
              divisions: 20,
              label: '${probability}%',
              onChanged: (value) {
                settingsService.updateProbability(position, number, value.round());
                setState(() {
                  _hasChanges = true;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPositionSummary(int position, SettingsService settingsService) {
    int totalProbability = 0;
    for (int number = 1; number <= 5; number++) {
      totalProbability += settingsService.settings.getProbability(position, number);
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: totalProbability == 100 ? Colors.green.shade50 : Colors.orange.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: totalProbability == 100 ? Colors.green.shade200 : Colors.orange.shade200,
        ),
      ),
      child: Row(
        children: [
          Icon(
            totalProbability == 100 ? Icons.check_circle : Icons.warning,
            color: totalProbability == 100 ? Colors.green.shade600 : Colors.orange.shade600,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              totalProbability == 100 
                ? '概率设置完善' 
                : '总概率: ${totalProbability}% (建议调整至100%)',
              style: TextStyle(
                color: totalProbability == 100 ? Colors.green.shade800 : Colors.orange.shade800,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButtons(SettingsService settingsService) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextButton(
              onPressed: () {
                _showResetDialog(settingsService);
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              child: Text(
                '重置默认',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('设置已保存'),
                    backgroundColor: Colors.green.shade600,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade600,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 4,
              ),
              child: const Text(
                '保存设置',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getNumberColor(int number) {
    switch (number) {
      case 1:
        return Colors.red.shade500;
      case 2:
        return Colors.blue.shade500;
      case 3:
        return Colors.green.shade500;
      case 4:
        return Colors.orange.shade500;
      case 5:
        return Colors.purple.shade500;
      default:
        return Colors.grey.shade500;
    }
  }

  String _getNumberText(int number) {
    switch (number) {
      case 1:
        return '一等奖';
      case 2:
        return '二等奖';
      case 3:
        return '三等奖';
      case 4:
        return '四等奖';
      case 5:
        return '五等奖';
      default:
        return '未知';
    }
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('使用说明'),
        content: const Text(
          '1. 每个标签页代表第几张翻开的卡片\n'
          '2. 滑动条设置各数字的出现概率(0-100%)\n'
          '3. 0%表示该数字不会出现\n'
          '4. 100%表示该数字必然出现\n'
          '5. 建议每个位置的总概率为100%\n'
          '6. 系统会确保每局游戏数字不重复',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('知道了'),
          ),
        ],
      ),
    );
  }

  void _showResetDialog(SettingsService settingsService) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('重置确认'),
        content: const Text('确定要重置为默认设置吗？所有自定义概率将被清除。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await settingsService.resetToDefault();
              setState(() {
                _hasChanges = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('已重置为默认设置'),
                  backgroundColor: Colors.orange.shade600,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text(
              '确定',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}