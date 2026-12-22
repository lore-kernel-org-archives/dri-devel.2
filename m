Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46782606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 05:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=pMHhEjpq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7E6D10E066;
	Tue, 22 Dec 2026 05:53:16 +0000 (UTC)
X-Greylist: delayed 430 seconds by postgrey-1.36 at gabe;
 Tue, 22 Dec 2026 05:53:10 UTC
Received: from ironport.ite.com.tw (itemail.ite.com.tw [60.251.196.230])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22D8810E010
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ite.com.tw; s=dkim;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=ZOsRAE++Lzh+uNjPREB8Foynh0CZ01wTTQeUzNovWhE=;
 b=pMHhEjpqFN05vK4jL/MxsZU6IC3aYIZBCxtuwctRXlq7/8iH2BmPL2g2
 HHRNcnL44Xup24h/ln1Zp6utuk0IF7mdRisY19d537+cSaHb2JviomPpN
 5U3U0UW7MC78FyyT7AmKleSleXX6DENc/m2VtGk5WyXL5d89Qn9VLTdk/
 doDdE3uaLtPV8A1MAZ4nRzbVQA6YVOBKFgg1EGxKanqHzAQlh+UmbET3r
 bI28pl9BNCpooTK7WYwuXsXMISOh3vW88NmSnMAx7QlB+gdlXjBhKyavT
 Sr4IRwvZDmLnC8yQw1PuqK6lStZq4me3RYfJPbdbp3Z7RS44c4KdWOVu0 w==;
X-CSE-ConnectionGUID: 4VSYMlfRSfmAwR+E8OMg/A==
X-CSE-MsgGUID: QPh1gJqzQQ+KtKoGmwsa5w==
Received: from unknown (HELO mse.ite.com.tw) ([192.168.35.30])
 by ironport.ite.com.tw with ESMTP; 22 Dec 2026 13:45:57 +0800
Received: from CSBMAIL1.internal.ite.com.tw (CSBMAIL1.internal.ite.com.tw
 [192.168.65.58]) by mse.ite.com.tw with ESMTP id 6BM5jtTZ002097;
 Tue, 22 Dec 2026 13:45:55 +0800 (+08)
 (envelope-from Pet.Weng@ite.com.tw)
Received: from [127.0.1.1] (192.168.72.6) by CSBMAIL1.internal.ite.com.tw
 (192.168.65.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 13:45:54 +0800
From: Pet Weng <pet.weng@ite.com.tw>
Subject: [PATCH v11 0/2] Add ITE IT61620 MIPI DSI to HDMI bridge driver
Date: Tue, 22 Dec 2026 13:44:55 +0800
Message-ID: <20261222-it61620-0714-v11-0-99bf1cb8d366@ite.com.tw>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFcOKmsC/3XSzU7DMAwH8FeZeqaT7SROwon3QBzSfLAc2FBbF
 dDUdyedBB2JkHKxpd8/dpRrN8Uxx6l7PFy7MS55ypdzKRAfDp0/ufNr7HMojY6AFGiUfZ4ZmaC
 /FW6Q5fiYEtmukPcxpvx5y3t+KfUpT/Nl/LrFL7h1/wlasIdeaEZkGWCw5inP8egvb8f5o9uSF
 tq1IVNpKloZTsoKGVRqtfjVCGArLTYd2FAAMlJio+WuCbnSsmgbKEWnjdQuNlrdaaJKq6JdGlh
 q64LwrtH8oxlQQKW5aA0uOVaWxKAarXctUFRab2/ODjl4EBy40eZOU323KRqiBtLok3K20fZe6
 0rbTQuywvjBBtNOjrBzi6r+LrBtLkwkx0we/s6+rus3K7Tf7doCAAA=
X-Change-ID: 20250714-it61620-0714-ab4ab4ceff29
To: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Luca
 Ceresoli <luca.ceresoli@bootlin.com>, Dmitry Baryshkov
 <dmitry.baryshkov@oss.qualcomm.com>
CC: <dri-devel@lists.freedesktop.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, Hermes Wu <hermes.Wu@ite.com.tw>, Kenneth
 Hung <kenneth.Hung@ite.com.tw>, Pet Weng <pet.weng@ite.com.tw>, Jau-chih
 Tseng <jau-chih.tseng@ite.com.tw>, Pin-yen Lin <treapking@google.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797918304; l=11410;
 i=pet.weng@ite.com.tw; s=20250702; h=from:subject:message-id;
 bh=XVJmpwmnpBx0FMIaDUXwjHFj058pbzlA7a4Sf6Ml9K8=;
 b=lni2ncDTfUW2gm5c0z6LVGff+ylIfPDtj9NOSXhQNW1fJLFYAXM0LUtniJelLyrzyaOE2RPv1
 xSwuWVXMdPlCEwVcpWWJVIDiS1mAo2Dt+Ge5bm24yrDjEUAeIhvYxK9
X-Developer-Key: i=pet.weng@ite.com.tw; a=ed25519;
 pk=wd08uBtTLb93x2ixbKVNsxiZPdMh1Ov4z5klodh2bqo=
X-ClientProxiedBy: CSBMAIL1.internal.ite.com.tw (192.168.65.58) To
 CSBMAIL1.internal.ite.com.tw (192.168.65.58)
X-TM-SNTS-SMTP: 53EEBF22E1779E9696A0005BF3B327AAC275A606774B63D633A430FE2D1593372002:8
X-MAIL: mse.ite.com.tw 6BM5jtTZ002097
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series adds support for the ITE IT61620 MIPI DSI to HDMI 
bridge chip.

The IT61620 is an I2C-controlled bridge that receives MIPI DSI input 
and outputs HDMI signals. A single-port MIPI DSI input is converted to 
an HDMI 1.4 output. This series introduces:
- A device tree binding YAML file describing the hardware
- A new DRM bridge driver implementing the basic functionality

Hotplug may be provided by the next bridge (typically hdmi-connector
with hpd-gpios). If that bridge already implements OP_HPD / OP_DETECT,
this driver leaves those ops to it and only receives hpd_notify().
Otherwise it owns connector status from the chip HPD pin. That pin also
carries HDCP Ri pulses, so chip HPD IRQs are debounced before
drm_bridge_hpd_notify().

Tested on: ITE evaluation setup, HDMI output with HPD

Signed-off-by: Pet Weng <pet.weng@ite.com.tw>
---
Changes in v11:
- New top-level series (not In-Reply-To v10); Link below points at v10
- Documentation/devicetree/bindings/display/bridge/ite,it61620.yaml:
  * Limit MIPI endpoint data-lanes to at most four lanes (sashiko on v10)
  * Use 1-based data-lanes numbering as lane 0 is the D-PHY clock lane;
    example stays <1 2 3 4> (same approach as ITE IT6162)
  * Constrain data-lanes to in-order lanes or full reversal <4 3 2 1>
    (driver only treats full reversal as lane-swap)
  * Add optional ite,hdmi-afe-mid / ite,hdmi-afe-low (24-byte AFE rows
    for TMDS clock > 150 MHz and <= 150 MHz; omit to use built-in
    profiles)
  * Drop Reviewed-by tags due to the above binding changes
- drm/bridge:
  * Drop Reviewed-by tags due to functional changes (please re-review)
  1. Threaded IRQ: use pm_runtime_get_if_active() instead of
     pm_runtime_get_if_in_use(); only handle the IRQ when the
     device is already active and never resume from IRQ context
     (same deadlock avoidance vs disable_irq() in runtime suspend)
  2. Optional DT overrides for the two-row HDMI AFE table via
     ite,hdmi-afe-mid / ite,hdmi-afe-low; omit keeps built-in profiles
  3. HDCP atomic_check: reject Type 1 content when protection is
     requested; on modeset downgrade Enabled to Desired; mark
     connectors_changed for content-protection-only updates
  4. hdmi_reset_hdcp(): if CP was Enabled, publish Desired before
     clearing encryption
  5. hpd_disable(): cancel_delayed_work() instead of
     cancel_delayed_work_sync() to avoid deadlock with hpd_mutex
  6. HDMI audio startup / prepare / shutdown: use
     pm_runtime_get_if_active() and skip register access when the
     chip is off
  7. Write HDMI infoframes after HDMI reset / power-on (inside
     hdmi_config_output), not before the reset in atomic_enable
  8. Kconfig: select DRM_DISPLAY_HDMI_STATE_HELPER and REGMAP_I2C;
     drop nonexistent DRM_HDMI_HELPER
  9. atomic_check may stretch adjusted_mode HFP for the DSI host;
     program the chip from the original mode
- Link to v10: https://lore.kernel.org/r/20260915-it61620-0714-v10-0-738e2a662c06@ite.com.tw

Changes in v10:
- dt-bindings: no change since v9; keep Reviewed-by from Krzysztof
- drm/bridge: dropped Reviewed-by from Dmitry due to functional changes
  1. HDMI IRQ: test int_status1 bits, not the TX_REG_INT1 address
  2. Use pm_runtime_get_if_in_use() in the threaded IRQ to avoid
     deadlocking with disable_irq() in runtime suspend
  3. Update HDCP content-protection from work that takes
     connection_mutex (do not call the helper from IRQ / hdcp_work)
  4. Serialize DDC abort on HDCP auth fail with ddc_lock
  5. Clamp KSV FIFO reads; treat an empty FIFO as an error
  6. Include the 8 M0 bytes in the HDCP SHA-1 input length
  7. Write AVI infoframe after clearing the AVI packet, not VSIF
  8. Write A0 pattern-generator registers through tx_regmap
  9. Parse MIPI endpoint data-lanes / lane-polarities; attach DSI with
     the parsed lane count instead of a hard-coded 4
 10. Implement OP_DETECT / OP_HPD when the next bridge does not:
     detect() and edid_read() resume the chip; hpd_enable() holds
     runtime PM; HPD IRQs are debounced; power-on W1Cs latched HPD_CHG
     before enable_irq()
 11. hpd_notify() does not touch runtime PM when this driver owns OP_HPD
 12. Use devm_pm_runtime_enable(); cancel HDCP/HPD work on remove and
     let devres unwind DSI, bridge and PM (no early mutex_destroy)
 13. Switch to drm_atomic_commit / atomic_create_state
 14. Use abs_diff() for the MIPI htotal delay; drop redundant
     pm_runtime_mark_last_busy(); log pre_enable resume failures
- Link to v9: https://lore.kernel.org/r/20260327-it61620-0714-v9-0-032938cb9d85@ite.com.tw

Changes in v9:
- Fix commit message wrapping to follow kernel style
- Run checkpatch.pl and address reported issues
- Restore Reviewed-by from Krzysztof as the change is non-functional
- Link to v8: https://lore.kernel.org/r/20260320-it61620-0714-v8-0-0e70271cf5a9@ite.com.tw

Changes in v8:
- dt-binding:
 1. Clarify the hardware differences between IT6162 and IT61620 in the
    description (IT61620 is single-port and lacks an internal MCU). 	[Krzysztof]
 2. Dropped Reviewed-by from Krzysztof due to description changes.
- Call drm_atomic_helper_connector_hdmi_clear_audio_infoframe() in audio
  shutdown path								[Dmitry]
- Link to v7: https://lore.kernel.org/r/20260313-it61620-0714-v7-0-36a16dc036d6@ite.com.tw

Changes in v7:
- The dt-bindings were previously reviewed by Krzysztof Kozlowski.
- drm/bridge:								[Dmitry]
 1. drop redundant register access wrappers and use regmap APIs directly
 2. use drm_dbg_kms() instead of drm_dbg() when printing display timing information
 3. use drm_display_mode directly for video timing
 4. add helper for writing 16-bit timing registers
 5. simplify HDMI interrupt handling
 6. add mono audio support
 7. program audio parameters directly
 8. inline audio infoframe disable logic
- MAINTAINERS: squash to driver patch					[Dmitry]
- Link to v6: https://lore.kernel.org/r/20260130-it61620-0714-v6-0-70afa65923b5@ite.com.tw

Changes in v6:
- In patch 1								[Luca] 
 1. Fix a typo in the commit message.
 2. Remove redundant assignment of bridge.funcs, which is already set by 
    devm_drm_bridge_alloc().
- Link to v5: https://lore.kernel.org/r/20251222-it61620-0714-v5-0-afb6479ad3ca@ite.com.tw

Changes in v5:
- Fix dt_binding_check errors by adding missing unevaluatedProperties constraints
  for port and endpoint nodes in the device tree binding.		[Rob]
- Link to v4: https://lore.kernel.org/r/20251216-it61620-0714-v4-0-9d2fea7847ae@ite.com.tw

Changes in v4:
- In patch 1								[Krzysztof]
 1. Remove redundant "description" fields from interrupts and regulators
 2. Drop pinctrl-names and pinctrl-0; driver does not require them
 3. Remove port/endpoint properties already covered by video interfaces schema
 4. Fix example indentation to 4 spaces for readability
- In patch 2								[Jani]
 1. Use connector->display_info from DRM helper instead of parsing EDID manually
- In patch 2								[Dmitry]
 1. Remove redundant powered check in reg access
 2. Use TMDS character rate instead of pixel clock for N/CTS
 3. Use consistent lowercase naming for tmds.
 4. Use test_bit() instead of custom bit-test helper
 5. Use tmds_char_rate_valid instead of custom mode_valid
 6. Use custom EDID read instead of DDC bus for segment handling
 7. Drop redundant atomic feature check
 8. Pass flags directly to drm_bridge_attach()
 9. Check DRM_BRIDGE_ATTACH_NO_CONNECTOR flag before drm_bridge_attach()
 10. Short-circuit HPD update if connector status unchanged
 11. Remove unnecessary NULL check for connector state
 12. Rename cached_edid to edid since it's no longer cached
 13. Remove redundant sample rate checks; rely on hdmi-codec validation
 14. Remove unsupported 18-bit audio sample size; rely on hdmi-codec
 15. Remove unnecessary fmt switch; rely on hdmi-codec defaults
 16. Check and propagate errors from it61620_audio_update_hw_params instead of
     ignoring them
- In patch 3								[Krzysztof]
 1. Remove unnecessary T: field pointing to git; subsystem already defines it
- Link to v3: https://lore.kernel.org/r/20251009-it61620-0714-v3-0-5d682d028441@ite.com.tw

Changes in v3:
- Wrapped description lines to comply with 80-character line length limit
  in patch 1.								[Rob]
- Renamed node from "it61620@58" to "bridge@58" in patch 1.		[Rob]
- Add port@2 for I2S audio input in patch 1.				[Dmitry]
- Updated the Kconfig dependency from CRYPTO and CRYPTO_HASH to 
  CRYPTO_LIB_SHA1 in patch 2.						[Eric]
- In patch 2								[Dmitry]
 1. Audio and InfoFrame
   - Rename audfmt to i2s_input_format for clarity.
   - Remove unused infoframe[HDMI_INFOFRAME_SIZE(AUDIO)].
 2. Platform data and structure
   - Drop platform data usage; migrate members into struct it61620
 3. Code organization
   - Reorder functions to avoid the need for forward declarations.
   - Add static inline to small helper functions
     (e.g. bridge_to_it61620()).
 4. HDCP handling
   - Make HDCP enable/disable conditional on conn_state->content_protection.
   - Report authentication result using drm_hdcp_update_content_protection().
 5. Error handling
   - Replace manual error path with dev_err_probe().
 6. Power management
   - Inline suspend/resume callbacks.
   - Use DEFINE_RUNTIME_DEV_PM_OPS() instead of explicit struct definition.
 7. Bridge callbacks
   - Drop empty bridge_detach().
   - Inline it61620_bridge_mode_valid().
 8. EDID handling
   - Remove unnecessary cached EDID duplication.
 9. Mode set and pixel clock
   - Move mode handling to atomic_enable().
   - Keep only pixelclock for future N/CTS audio calculations.
 10. Logging
    - Replace noisy drm_err() calls with drm_dbg().
 11. InfoFrame support
    - Add support for SPD and Vendor InfoFrames.
- Link to v2: https://lore.kernel.org/r/20250828-it61620-0714-v2-0-586f5934d5f8@ite.com.tw

Changes in v2:
- Call the sha1() library function instead of using the crypto_shash
  "sha1" in patch 2.
- Rewrite it61620_hdmi_ddc_wait() with readx_poll_timeout() in patch 2.	[Pin-yen]
- Rewrite it61620_hdmi_hdcp_wait_ksv_list() with readx_poll_timeout() in
  patch 2.
- Replace interrupts-extended with interrupts in patch 1.		[Rob]
- Replace dsi-lanes with the standard property data-lanes from the graph
  binding.								[Rob]
- Replace "#/$defs/port-base" with "#/properties/port" in patch 1.	[Rob]
- Drop unused labels and "hdmi" for the node name.			[Rob]
- Drop status in patch 1.						[Rob]
- Link to v1: https://lore.kernel.org/r/20250714-it61620-0714-v1-0-3761164d0b98@ite.com.tw

---
Pet Weng (2):
      dt-bindings: display: Add ITE IT61620 MIPI DSI to HDMI bridge
      drm/bridge: Add ITE IT61620 MIPI DSI to HDMI bridge driver

 .../bindings/display/bridge/ite,it61620.yaml       |  197 ++
 MAINTAINERS                                        |    7 +
 drivers/gpu/drm/bridge/Kconfig                     |   19 +
 drivers/gpu/drm/bridge/Makefile                    |    1 +
 drivers/gpu/drm/bridge/ite-it61620.c               | 3016 ++++++++++++++++++++
 5 files changed, 3240 insertions(+)
---
base-commit: 1223ebe9604b2eca5d8f56c15a239b03ae332a83
change-id: 20250714-it61620-0714-ab4ab4ceff29

Best regards,
-- 
Pet Weng <pet.weng@ite.com.tw>

