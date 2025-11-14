import 'package:flutter/material.dart';

class AlarmNotificationPage extends StatefulWidget {
  const AlarmNotificationPage({Key? key}) : super(key: key);

  @override
  State<AlarmNotificationPage> createState() => _AlarmNotificationPageState();
}

class _AlarmNotificationPageState extends State<AlarmNotificationPage> {
  bool _notificationsEnabled = true;
  bool _vibrationEnabled = true;
  bool _doNotDisturbOverride = false;
  double _volume = 0.7;
  int _snoozeDuration = 10; // en minutes
  
  final List<int> _snoozeDurations = [5, 10, 15, 30];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Alarm notification',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: ListView(
        children: [
          // ON/OFF Notifications
          _buildSettingsTile(
            icon: Icons.notifications,
            iconColor: Colors.blue,
            title: 'ON/OFF notifications',
            subtitle: _notificationsEnabled 
                ? 'Notifications activées' 
                : 'Notifications désactivées',
            trailing: Switch(
              value: _notificationsEnabled,
              onChanged: (value) {
                setState(() {
                  _notificationsEnabled = value;
                });
              },
              activeColor: const Color(0xFF5A9B9B),
            ),
          ),
          
          const SizedBox(height: 10),
          
          // Vibration
          _buildSettingsTile(
            icon: Icons.vibration,
            iconColor: Colors.orange,
            title: 'Vibration',
            subtitle: (_doNotDisturbOverride || !_notificationsEnabled)
                ? 'Non disponible'
                : (_vibrationEnabled 
                    ? 'Vibration activée' 
                    : 'Vibration désactivée'),
            trailing: Switch(
              value: _vibrationEnabled,
              onChanged: (_notificationsEnabled && !_doNotDisturbOverride) ? (value) {
                setState(() {
                  _vibrationEnabled = value;
                });
              } : null,
              activeColor: const Color(0xFF5A9B9B),
            ),
          ),
          
          const SizedBox(height: 10),
          
          // Volume
          _buildVolumeSettingsTile(),
          
          const SizedBox(height: 10),
          
          // Snooze Duration
          _buildSettingsTile(
            icon: Icons.snooze,
            iconColor: Colors.purple,
            title: 'Snooze duration',
            subtitle: (_doNotDisturbOverride || !_notificationsEnabled)
                ? 'Non disponible'
                : '$_snoozeDuration minutes',
            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
            onTap: (_notificationsEnabled && !_doNotDisturbOverride) ? () => _showSnoozeDurationPicker() : null,
          ),
          
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    final bool isEnabled = _notificationsEnabled && !_doNotDisturbOverride;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: isEnabled ? iconColor : Colors.grey,
            size: 24,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isEnabled ? Colors.black87 : Colors.grey,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 14,
            color: isEnabled ? Colors.grey[600] : Colors.grey[400],
          ),
        ),
        trailing: trailing,
        onTap: isEnabled ? onTap : null,
      ),
    );
  }

  Widget _buildVolumeSettingsTile() {
    final bool isEnabled = _notificationsEnabled && !_doNotDisturbOverride;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.volume_up,
                    color: isEnabled ? Colors.green : Colors.grey,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Volume',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isEnabled ? Colors.black87 : Colors.grey,
                        ),
                      ),
                      Text(
                        (_doNotDisturbOverride || !_notificationsEnabled)
                            ? 'Non disponible'
                            : '${(_volume * 100).round()}%',
                        style: TextStyle(
                          fontSize: 14,
                          color: isEnabled ? Colors.grey[600] : Colors.grey[400],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  Icons.volume_mute,
                  color: isEnabled ? Colors.grey : Colors.grey[400],
                  size: 20,
                ),
                Expanded(
                  child: Slider(
                    value: _volume,
                    onChanged: isEnabled ? (value) {
                      setState(() {
                        _volume = value;
                      });
                    } : null,
                    activeColor: const Color(0xFF5A9B9B),
                    inactiveColor: Colors.grey[300],
                  ),
                ),
                Icon(
                  Icons.volume_up,
                  color: isEnabled ? Colors.grey : Colors.grey[400],
                  size: 20,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showSnoozeDurationPicker() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Durée du report',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              ..._snoozeDurations.map((duration) {
                return ListTile(
                  title: Text('$duration minutes'),
                  trailing: _snoozeDuration == duration 
                      ? const Icon(Icons.check, color: Color(0xFF5A9B9B))
                      : null,
                  onTap: () {
                    setState(() {
                      _snoozeDuration = duration;
                    });
                    Navigator.pop(context);
                  },
                );
              }).toList(),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}