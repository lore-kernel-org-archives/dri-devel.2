Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8331E606A681
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bq4qLZ8q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7E3811329A;
	Thu, 17 Dec 2026 17:36:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 506E0113287;
 Thu, 17 Dec 2026 17:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797528999; x=1829064999;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=jIYHN881ols+AD/Rov9/+WbkUDbViOoNN/Z8XiRaw1Y=;
 b=Bq4qLZ8q54s22ZblHEMItrGJS87Xf9o0BfyOEGTglI92IdY3VwdAPa9s
 jrftyp0cHZ2afF3z50wDdvpQs158sc9nVsEmNhgWbfGi0I6bopVb9x7ZY
 fppV8kq+5bpPJsH8RTsj30Abh1ofUXFWKJUqO9sNPoK8QZwWvJ3Lb5gWv
 dUs2n+upneyV4p7uzxtnith7zgrklyv+zAPkv5RL+ER1PQpotVbidIISx
 aJ3zmhaMCxt62+XL5gcECTbpMDNWO19LUuRMPQ0Uwm3FLS+ihgI+P66QE
 mJsTdeZOHWucn3Yjcgz8Oz3g+bUR13rXpwPsUs7pzpRAtghUzmhjHYU/s w==;
X-CSE-ConnectionGUID: QGD6fFKhRi24x162eiIDcA==
X-CSE-MsgGUID: ZYjC/jHsS3eCR11MY1PF2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6707722"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6707722"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:36:39 -0800
X-CSE-ConnectionGUID: Km1CdlySSbieL8WdsF/DkA==
X-CSE-MsgGUID: k2P/LkKSRWq5280B6XBFQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17475031"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:36:37 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, jani.nikula@intel.com, jeevan.b@intel.com
Subject: [PATCH v4 4/4] drm/i915/display: remove ifdef I915
Date: Thu, 17 Dec 2026 19:36:16 +0200
Message-ID: <39205623e9163f701a37ce5561cfcb0c6961442d.1797528775.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797528775.git.jani.nikula@intel.com>
References: <cover.1797528775.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that all the display files are built into the intel-display.ko
module, remove the ifdef I915.

$ unifdef -m -D I915 $(git ls-files -- drivers/gpu/drm/i915/display/)

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/Makefile                 |   5 -
 drivers/gpu/drm/i915/display/Makefile         |   3 -
 drivers/gpu/drm/i915/display/g4x_dp.h         |  18 ---
 drivers/gpu/drm/i915/display/g4x_hdmi.h       |  13 ---
 drivers/gpu/drm/i915/display/hsw_ips.h        |  35 ------
 drivers/gpu/drm/i915/display/i9xx_plane.h     |  27 -----
 drivers/gpu/drm/i915/display/i9xx_wm.h        |  17 ---
 drivers/gpu/drm/i915/display/intel_crt.h      |  14 ---
 .../gpu/drm/i915/display/intel_dp_link_caps.c |   3 -
 .../gpu/drm/i915/display/intel_dp_link_caps.h |   4 -
 .../drm/i915/display/intel_dp_link_training.c |   3 -
 .../drm/i915/display/intel_dp_link_training.h |   4 -
 drivers/gpu/drm/i915/display/intel_dpio_phy.h | 104 ------------------
 drivers/gpu/drm/i915/display/intel_dvo.h      |   6 -
 .../gpu/drm/i915/display/intel_lpe_audio.h    |  18 ---
 drivers/gpu/drm/i915/display/intel_lvds.h     |  19 ----
 .../gpu/drm/i915/display/intel_pch_display.h  |  53 ---------
 .../gpu/drm/i915/display/intel_pch_refclk.h   |  23 ----
 drivers/gpu/drm/i915/display/intel_sdvo.h     |  13 ---
 drivers/gpu/drm/i915/display/intel_sprite.h   |   8 --
 drivers/gpu/drm/i915/display/intel_tv.h       |   6 -
 drivers/gpu/drm/i915/display/intel_vblank.c   |  10 --
 .../i915/display/tests/intel_dp_link_test.c   |   5 -
 drivers/gpu/drm/i915/display/vlv_clock.h      |  23 ----
 drivers/gpu/drm/i915/display/vlv_dsi.h        |  13 ---
 drivers/gpu/drm/i915/display/vlv_dsi_pll.h    |  14 ---
 26 files changed, 461 deletions(-)

diff --git a/drivers/gpu/drm/i915/Makefile b/drivers/gpu/drm/i915/Makefile
index 78d16a573215..e61570fc1ca9 100644
--- a/drivers/gpu/drm/i915/Makefile
+++ b/drivers/gpu/drm/i915/Makefile
@@ -9,11 +9,6 @@ subdir-ccflags-y += $(call cc-option, -Wformat-truncation)
 # Enable -Werror in CI and development
 subdir-ccflags-$(CONFIG_DRM_I915_WERROR) += -Werror
 
-# Support compiling the display code separately for both i915 and xe
-# drivers. Define I915 when building i915.
-# FIXME: Remove this. Still needed for header test.
-subdir-ccflags-y += -DI915
-
 # FIXME: Disable tracepoints on i915 for PREEMPT_RT, unfortunately
 # it's an all or nothing flag. You cannot selectively disable
 # only some tracepoints.
diff --git a/drivers/gpu/drm/i915/display/Makefile b/drivers/gpu/drm/i915/display/Makefile
index e931949a0738..f73057e52b0a 100644
--- a/drivers/gpu/drm/i915/display/Makefile
+++ b/drivers/gpu/drm/i915/display/Makefile
@@ -5,9 +5,6 @@
 subdir-ccflags-y += \
 	-I$(srctree)/drivers/gpu/drm/i915/
 
-# FIXME: Remove this.
-subdir-ccflags-y += -DI915
-
 # modesetting core code
 intel-display-y += \
 	hsw_ips.o \
diff --git a/drivers/gpu/drm/i915/display/g4x_dp.h b/drivers/gpu/drm/i915/display/g4x_dp.h
index 99de690ebe7f..be8d0d126e66 100644
--- a/drivers/gpu/drm/i915/display/g4x_dp.h
+++ b/drivers/gpu/drm/i915/display/g4x_dp.h
@@ -17,29 +17,11 @@ struct intel_display;
 struct intel_dp;
 struct intel_encoder;
 
-#ifdef I915
 const struct dpll *vlv_get_dpll(struct intel_display *display);
 bool g4x_dp_port_enabled(struct intel_display *display,
 			 intel_reg_t dp_reg, enum port port,
 			 enum pipe *pipe);
 bool g4x_dp_init(struct intel_display *display,
 		 intel_reg_t output_reg, enum port port);
-#else
-static inline const struct dpll *vlv_get_dpll(struct intel_display *display)
-{
-	return NULL;
-}
-static inline bool g4x_dp_port_enabled(struct intel_display *display,
-				       intel_reg_t dp_reg, int port,
-				       enum pipe *pipe)
-{
-	return false;
-}
-static inline bool g4x_dp_init(struct intel_display *display,
-			       intel_reg_t output_reg, int port)
-{
-	return false;
-}
-#endif
 
 #endif
diff --git a/drivers/gpu/drm/i915/display/g4x_hdmi.h b/drivers/gpu/drm/i915/display/g4x_hdmi.h
index 7586b1a6e0de..fe23a3792fe5 100644
--- a/drivers/gpu/drm/i915/display/g4x_hdmi.h
+++ b/drivers/gpu/drm/i915/display/g4x_hdmi.h
@@ -15,22 +15,9 @@ struct drm_atomic_commit;
 struct drm_connector;
 struct intel_display;
 
-#ifdef I915
 bool g4x_hdmi_init(struct intel_display *display,
 		   intel_reg_t hdmi_reg, enum port port);
 int g4x_hdmi_connector_atomic_check(struct drm_connector *connector,
 				    struct drm_atomic_commit *state);
-#else
-static inline bool g4x_hdmi_init(struct intel_display *display,
-				 intel_reg_t hdmi_reg, int port)
-{
-	return false;
-}
-static inline int g4x_hdmi_connector_atomic_check(struct drm_connector *connector,
-						  struct drm_atomic_commit *state)
-{
-	return 0;
-}
-#endif
 
 #endif
diff --git a/drivers/gpu/drm/i915/display/hsw_ips.h b/drivers/gpu/drm/i915/display/hsw_ips.h
index 7af12f88a8ce..376eff769876 100644
--- a/drivers/gpu/drm/i915/display/hsw_ips.h
+++ b/drivers/gpu/drm/i915/display/hsw_ips.h
@@ -12,7 +12,6 @@ struct intel_atomic_state;
 struct intel_crtc;
 struct intel_crtc_state;
 
-#ifdef I915
 bool hsw_ips_disable(const struct intel_crtc_state *crtc_state);
 bool hsw_ips_pre_update(struct intel_atomic_state *state,
 			struct intel_crtc *crtc);
@@ -24,39 +23,5 @@ int hsw_ips_compute_config(struct intel_atomic_state *state,
 			   struct intel_crtc *crtc);
 void hsw_ips_get_config(struct intel_crtc_state *crtc_state);
 void hsw_ips_crtc_debugfs_add(struct intel_crtc *crtc);
-#else
-static inline bool hsw_ips_disable(const struct intel_crtc_state *crtc_state)
-{
-	return false;
-}
-static inline bool hsw_ips_pre_update(struct intel_atomic_state *state,
-				      struct intel_crtc *crtc)
-{
-	return false;
-}
-static inline void hsw_ips_post_update(struct intel_atomic_state *state,
-				       struct intel_crtc *crtc)
-{
-}
-static inline bool hsw_crtc_supports_ips(struct intel_crtc *crtc)
-{
-	return false;
-}
-static inline int hsw_ips_min_cdclk(const struct intel_crtc_state *crtc_state)
-{
-	return 0;
-}
-static inline int hsw_ips_compute_config(struct intel_atomic_state *state,
-					 struct intel_crtc *crtc)
-{
-	return 0;
-}
-static inline void hsw_ips_get_config(struct intel_crtc_state *crtc_state)
-{
-}
-static inline void hsw_ips_crtc_debugfs_add(struct intel_crtc *crtc)
-{
-}
-#endif
 
 #endif /* __HSW_IPS_H__ */
diff --git a/drivers/gpu/drm/i915/display/i9xx_plane.h b/drivers/gpu/drm/i915/display/i9xx_plane.h
index ec78bf4dd35e..301e5be14ad7 100644
--- a/drivers/gpu/drm/i915/display/i9xx_plane.h
+++ b/drivers/gpu/drm/i915/display/i9xx_plane.h
@@ -17,7 +17,6 @@ struct intel_initial_plane_config;
 struct intel_plane;
 struct intel_plane_state;
 
-#ifdef I915
 unsigned int i965_plane_max_stride(struct intel_plane *plane,
 				   const struct drm_format_info *info,
 				   u64 modifier, unsigned int rotation);
@@ -34,31 +33,5 @@ void i9xx_get_initial_plane_config(struct intel_crtc *crtc,
 				   struct intel_initial_plane_config *plane_config);
 bool i9xx_fixup_initial_plane_config(struct intel_crtc *crtc,
 				     const struct intel_initial_plane_config *plane_config);
-#else
-static inline unsigned int i965_plane_max_stride(struct intel_plane *plane,
-						 u32 pixel_format, u64 modifier,
-						 unsigned int rotation)
-{
-	return 0;
-}
-static inline int i9xx_check_plane_surface(struct intel_plane_state *plane_state)
-{
-	return 0;
-}
-static inline struct intel_plane *
-intel_primary_plane_create(struct intel_display *display, int pipe)
-{
-	return NULL;
-}
-static inline void i9xx_get_initial_plane_config(struct intel_crtc *crtc,
-						 struct intel_initial_plane_config *plane_config)
-{
-}
-static inline bool i9xx_fixup_initial_plane_config(struct intel_crtc *crtc,
-						   const struct intel_initial_plane_config *plane_config)
-{
-	return false;
-}
-#endif
 
 #endif
diff --git a/drivers/gpu/drm/i915/display/i9xx_wm.h b/drivers/gpu/drm/i915/display/i9xx_wm.h
index 7bb363b2a756..61d58909184c 100644
--- a/drivers/gpu/drm/i915/display/i9xx_wm.h
+++ b/drivers/gpu/drm/i915/display/i9xx_wm.h
@@ -12,26 +12,9 @@ struct intel_crtc_state;
 struct intel_display;
 struct intel_plane_state;
 
-#ifdef I915
 bool ilk_disable_cxsr(struct intel_display *display);
 void ilk_wm_sanitize(struct intel_display *display);
 bool intel_set_memory_cxsr(struct intel_display *display, bool enable);
 void i9xx_wm_init(struct intel_display *display);
-#else
-static inline bool ilk_disable_cxsr(struct intel_display *display)
-{
-	return false;
-}
-static inline void ilk_wm_sanitize(struct intel_display *display)
-{
-}
-static inline bool intel_set_memory_cxsr(struct intel_display *display, bool enable)
-{
-	return false;
-}
-static inline void i9xx_wm_init(struct intel_display *display)
-{
-}
-#endif
 
 #endif /* __I9XX_WM_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_crt.h b/drivers/gpu/drm/i915/display/intel_crt.h
index 7d0ae8d8c28d..704ca25198ce 100644
--- a/drivers/gpu/drm/i915/display/intel_crt.h
+++ b/drivers/gpu/drm/i915/display/intel_crt.h
@@ -12,23 +12,9 @@ enum pipe;
 struct drm_encoder;
 struct intel_display;
 
-#ifdef I915
 bool intel_crt_port_enabled(struct intel_display *display,
 			    intel_reg_t adpa_reg, enum pipe *pipe);
 void intel_crt_init(struct intel_display *display);
 void intel_crt_reset(struct drm_encoder *encoder);
-#else
-static inline bool intel_crt_port_enabled(struct intel_display *display,
-					  intel_reg_t adpa_reg, enum pipe *pipe)
-{
-	return false;
-}
-static inline void intel_crt_init(struct intel_display *display)
-{
-}
-static inline void intel_crt_reset(struct drm_encoder *encoder)
-{
-}
-#endif
 
 #endif /* __INTEL_CRT_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_caps.c b/drivers/gpu/drm/i915/display/intel_dp_link_caps.c
index f8b7a23987b7..ef6388aa6d4c 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_caps.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_caps.c
@@ -1299,15 +1299,12 @@ void intel_dp_link_caps_cleanup(struct intel_dp_link_caps *link_caps)
 #define INTEL_DP_LINK_CAPS_TEST_OPS_INIT \
 	INTEL_DP_LINK_CAPS_TEST_OPS_MEMBERS(__INIT_MEMBER)
 
-#ifdef I915
 
 const struct intel_dp_link_caps_test_ops i915_display_dp_link_caps_test_ops = {
 	INTEL_DP_LINK_CAPS_TEST_OPS_INIT
 };
 EXPORT_SYMBOL_IF_KUNIT(i915_display_dp_link_caps_test_ops);
 
-#endif	/* I915 */
-
 #undef INTEL_DP_LINK_CAPS_TEST_OPS_INIT
 #undef __INIT_MEMBER
 
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_caps.h b/drivers/gpu/drm/i915/display/intel_dp_link_caps.h
index a0a88efb9546..4b199a1eb7a4 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_caps.h
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_caps.h
@@ -184,11 +184,7 @@ struct intel_dp_link_caps_test_ops {
 #undef INTEL_DP_LINK_CAPS_TEST_OPS_DECLARE
 #undef __DECLARE_MEMBER
 
-#ifdef I915
 extern const struct intel_dp_link_caps_test_ops i915_display_dp_link_caps_test_ops;
-#else
-extern const struct intel_dp_link_caps_test_ops intel_display_dp_link_caps_test_ops;
-#endif	/* I915 */
 
 #endif	/* CONFIG_KUNIT */
 
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
index 5b84694f7f82..1636dbd59c0e 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -2834,15 +2834,12 @@ void intel_dp_link_training_cleanup(struct intel_dp_link_training *link_training
 #define INTEL_DP_LINK_TRAINING_TEST_OPS_INIT \
 	INTEL_DP_LINK_TRAINING_TEST_OPS_MEMBERS(__INIT_MEMBER)
 
-#ifdef I915
 
 const struct intel_dp_link_training_test_ops i915_display_dp_link_training_test_ops = {
 	INTEL_DP_LINK_TRAINING_TEST_OPS_INIT
 };
 EXPORT_SYMBOL_IF_KUNIT(i915_display_dp_link_training_test_ops);
 
-#endif	/* I915 */
-
 #undef INTEL_DP_LINK_TRAINING_TEST_OPS_INIT
 #undef __INIT_MEMBER
 
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.h b/drivers/gpu/drm/i915/display/intel_dp_link_training.h
index 2930239f38c0..f121ed1888e8 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.h
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.h
@@ -92,11 +92,7 @@ struct intel_dp_link_training_test_ops {
 #undef INTEL_DP_LINK_TRAINING_TEST_OPS_DECLARE
 #undef __DECLARE_MEMBER
 
-#ifdef I915
 extern const struct intel_dp_link_training_test_ops i915_display_dp_link_training_test_ops;
-#else
-extern const struct intel_dp_link_training_test_ops intel_display_dp_link_training_test_ops;
-#endif	/* I915 */
 
 #endif	/* CONFIG_KUNIT */
 
diff --git a/drivers/gpu/drm/i915/display/intel_dpio_phy.h b/drivers/gpu/drm/i915/display/intel_dpio_phy.h
index 35baede3d6ad..b7a2b00ecb84 100644
--- a/drivers/gpu/drm/i915/display/intel_dpio_phy.h
+++ b/drivers/gpu/drm/i915/display/intel_dpio_phy.h
@@ -26,7 +26,6 @@ enum dpio_phy {
 	DPIO_PHY2,
 };
 
-#ifdef I915
 void bxt_port_to_phy_channel(struct intel_display *display, enum port port,
 			     enum dpio_phy *phy, enum dpio_channel *ch);
 void bxt_dpio_phy_set_signal_levels(struct intel_encoder *encoder,
@@ -74,108 +73,5 @@ void vlv_phy_reset_lanes(struct intel_encoder *encoder,
 			 const struct intel_crtc_state *old_crtc_state);
 void vlv_wait_port_ready(struct intel_encoder *encoder,
 			 unsigned int expected_mask);
-#else
-static inline void bxt_port_to_phy_channel(struct intel_display *display, enum port port,
-					   enum dpio_phy *phy, enum dpio_channel *ch)
-{
-}
-static inline void bxt_dpio_phy_set_signal_levels(struct intel_encoder *encoder,
-						  const struct intel_crtc_state *crtc_state)
-{
-}
-static inline void bxt_dpio_phy_init(struct intel_display *display, enum dpio_phy phy)
-{
-}
-static inline void bxt_dpio_phy_uninit(struct intel_display *display, enum dpio_phy phy)
-{
-}
-static inline bool bxt_dpio_phy_is_enabled(struct intel_display *display,
-					   enum dpio_phy phy)
-{
-	return false;
-}
-static inline bool bxt_dpio_phy_verify_state(struct intel_display *display,
-					     enum dpio_phy phy)
-{
-	return true;
-}
-static inline u8 bxt_dpio_phy_calc_lane_lat_optim_mask(u8 lane_count)
-{
-	return 0;
-}
-static inline void bxt_dpio_phy_set_lane_optim_mask(struct intel_encoder *encoder,
-						    u8 lane_lat_optim_mask)
-{
-}
-static inline u8 bxt_dpio_phy_get_lane_lat_optim_mask(struct intel_encoder *encoder)
-{
-	return 0;
-}
-static inline enum dpio_channel vlv_dig_port_to_channel(struct intel_digital_port *dig_port)
-{
-	return DPIO_CH0;
-}
-static inline enum dpio_phy vlv_dig_port_to_phy(struct intel_digital_port *dig_port)
-{
-	return DPIO_PHY0;
-}
-static inline enum dpio_phy vlv_pipe_to_phy(enum pipe pipe)
-{
-	return DPIO_PHY0;
-}
-static inline enum dpio_channel vlv_pipe_to_channel(enum pipe pipe)
-{
-	return DPIO_CH0;
-}
-static inline void chv_set_phy_signal_level(struct intel_encoder *encoder,
-					    const struct intel_crtc_state *crtc_state,
-					    u32 deemph_reg_value, u32 margin_reg_value,
-					    bool uniq_trans_scale)
-{
-}
-static inline void chv_data_lane_soft_reset(struct intel_encoder *encoder,
-					    const struct intel_crtc_state *crtc_state,
-					    bool reset)
-{
-}
-static inline void chv_phy_pre_pll_enable(struct intel_encoder *encoder,
-					  const struct intel_crtc_state *crtc_state)
-{
-}
-static inline void chv_phy_pre_encoder_enable(struct intel_encoder *encoder,
-					      const struct intel_crtc_state *crtc_state)
-{
-}
-static inline void chv_phy_release_cl2_override(struct intel_encoder *encoder)
-{
-}
-static inline void chv_phy_post_pll_disable(struct intel_encoder *encoder,
-					    const struct intel_crtc_state *old_crtc_state)
-{
-}
-
-static inline void vlv_set_phy_signal_level(struct intel_encoder *encoder,
-					    const struct intel_crtc_state *crtc_state,
-					    u32 demph_reg_value, u32 preemph_reg_value,
-					    u32 uniqtranscale_reg_value, u32 tx3_demph)
-{
-}
-static inline void vlv_phy_pre_pll_enable(struct intel_encoder *encoder,
-					  const struct intel_crtc_state *crtc_state)
-{
-}
-static inline void vlv_phy_pre_encoder_enable(struct intel_encoder *encoder,
-					      const struct intel_crtc_state *crtc_state)
-{
-}
-static inline void vlv_phy_reset_lanes(struct intel_encoder *encoder,
-				       const struct intel_crtc_state *old_crtc_state)
-{
-}
-static inline void vlv_wait_port_ready(struct intel_encoder *encoder,
-				       unsigned int expected_mask)
-{
-}
-#endif
 
 #endif /* __INTEL_DPIO_PHY_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_dvo.h b/drivers/gpu/drm/i915/display/intel_dvo.h
index 83776552fc87..e1241a26ecc1 100644
--- a/drivers/gpu/drm/i915/display/intel_dvo.h
+++ b/drivers/gpu/drm/i915/display/intel_dvo.h
@@ -8,12 +8,6 @@
 
 struct intel_display;
 
-#ifdef I915
 void intel_dvo_init(struct intel_display *display);
-#else
-static inline void intel_dvo_init(struct intel_display *display)
-{
-}
-#endif
 
 #endif /* __INTEL_DVO_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_lpe_audio.h b/drivers/gpu/drm/i915/display/intel_lpe_audio.h
index 5234e11fd662..451769a68e43 100644
--- a/drivers/gpu/drm/i915/display/intel_lpe_audio.h
+++ b/drivers/gpu/drm/i915/display/intel_lpe_audio.h
@@ -12,29 +12,11 @@ enum port;
 enum transcoder;
 struct intel_display;
 
-#ifdef I915
 int  intel_lpe_audio_init(struct intel_display *display);
 void intel_lpe_audio_teardown(struct intel_display *display);
 void intel_lpe_audio_irq_handler(struct intel_display *display);
 void intel_lpe_audio_notify(struct intel_display *display,
 			    enum transcoder cpu_transcoder, enum port port,
 			    const void *eld, int ls_clock, bool dp_output);
-#else
-static inline int intel_lpe_audio_init(struct intel_display *display)
-{
-	return -ENODEV;
-}
-static inline void intel_lpe_audio_teardown(struct intel_display *display)
-{
-}
-static inline void intel_lpe_audio_irq_handler(struct intel_display *display)
-{
-}
-static inline void intel_lpe_audio_notify(struct intel_display *display,
-					  enum transcoder cpu_transcoder, enum port port,
-					  const void *eld, int ls_clock, bool dp_output)
-{
-}
-#endif
 
 #endif /* __INTEL_LPE_AUDIO_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_lvds.h b/drivers/gpu/drm/i915/display/intel_lvds.h
index 6ac70d5e8ce6..9b4c70693b4b 100644
--- a/drivers/gpu/drm/i915/display/intel_lvds.h
+++ b/drivers/gpu/drm/i915/display/intel_lvds.h
@@ -13,29 +13,10 @@
 enum pipe;
 struct intel_display;
 
-#ifdef I915
 bool intel_lvds_port_enabled(struct intel_display *display,
 			     intel_reg_t lvds_reg, enum pipe *pipe);
 void intel_lvds_init(struct intel_display *display);
 struct intel_encoder *intel_get_lvds_encoder(struct intel_display *display);
 bool intel_is_dual_link_lvds(struct intel_display *display);
-#else
-static inline bool intel_lvds_port_enabled(struct intel_display *display,
-					   intel_reg_t lvds_reg, enum pipe *pipe)
-{
-	return false;
-}
-static inline void intel_lvds_init(struct intel_display *display)
-{
-}
-static inline struct intel_encoder *intel_get_lvds_encoder(struct intel_display *display)
-{
-	return NULL;
-}
-static inline bool intel_is_dual_link_lvds(struct intel_display *display)
-{
-	return false;
-}
-#endif
 
 #endif /* __INTEL_LVDS_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_pch_display.h b/drivers/gpu/drm/i915/display/intel_pch_display.h
index cd6b3ed05887..3d409d0f5655 100644
--- a/drivers/gpu/drm/i915/display/intel_pch_display.h
+++ b/drivers/gpu/drm/i915/display/intel_pch_display.h
@@ -15,7 +15,6 @@ struct intel_crtc_state;
 struct intel_display;
 struct intel_link_m_n;
 
-#ifdef I915
 bool intel_has_pch_trancoder(struct intel_display *display,
 			     enum pipe pch_transcoder);
 enum pipe intel_crtc_pch_transcoder(struct intel_crtc *crtc);
@@ -42,57 +41,5 @@ void intel_pch_transcoder_get_m2_n2(struct intel_crtc *crtc,
 				    struct intel_link_m_n *m_n);
 
 void intel_pch_sanitize(struct intel_display *display);
-#else
-static inline bool intel_has_pch_trancoder(struct intel_display *display,
-					   enum pipe pch_transcoder)
-{
-	return false;
-}
-static inline int intel_crtc_pch_transcoder(struct intel_crtc *crtc)
-{
-	return 0;
-}
-static inline void ilk_pch_pre_enable(struct intel_atomic_state *state,
-				      struct intel_crtc *crtc)
-{
-}
-static inline void ilk_pch_enable(struct intel_atomic_state *state,
-				  struct intel_crtc *crtc)
-{
-}
-static inline void ilk_pch_disable(struct intel_atomic_state *state,
-				   struct intel_crtc *crtc)
-{
-}
-static inline void ilk_pch_post_disable(struct intel_atomic_state *state,
-					struct intel_crtc *crtc)
-{
-}
-static inline void ilk_pch_get_config(struct intel_crtc_state *crtc_state)
-{
-}
-static inline void lpt_pch_enable(struct intel_atomic_state *state,
-				  struct intel_crtc *crtc)
-{
-}
-static inline void lpt_pch_disable(struct intel_atomic_state *state,
-				   struct intel_crtc *crtc)
-{
-}
-static inline void lpt_pch_get_config(struct intel_crtc_state *crtc_state)
-{
-}
-static inline void intel_pch_transcoder_get_m1_n1(struct intel_crtc *crtc,
-						  struct intel_link_m_n *m_n)
-{
-}
-static inline void intel_pch_transcoder_get_m2_n2(struct intel_crtc *crtc,
-						  struct intel_link_m_n *m_n)
-{
-}
-static inline void intel_pch_sanitize(struct intel_display *display)
-{
-}
-#endif
 
 #endif
diff --git a/drivers/gpu/drm/i915/display/intel_pch_refclk.h b/drivers/gpu/drm/i915/display/intel_pch_refclk.h
index 25cc53c568bc..756923539806 100644
--- a/drivers/gpu/drm/i915/display/intel_pch_refclk.h
+++ b/drivers/gpu/drm/i915/display/intel_pch_refclk.h
@@ -11,7 +11,6 @@
 struct intel_crtc_state;
 struct intel_display;
 
-#ifdef I915
 void lpt_program_iclkip(const struct intel_crtc_state *crtc_state);
 void lpt_disable_iclkip(struct intel_display *display);
 int lpt_get_iclkip(struct intel_display *display);
@@ -19,27 +18,5 @@ int lpt_iclkip(const struct intel_crtc_state *crtc_state);
 
 void intel_init_pch_refclk(struct intel_display *display);
 void lpt_disable_clkout_dp(struct intel_display *display);
-#else
-static inline void lpt_program_iclkip(const struct intel_crtc_state *crtc_state)
-{
-}
-static inline void lpt_disable_iclkip(struct intel_display *display)
-{
-}
-static inline int lpt_get_iclkip(struct intel_display *display)
-{
-	return 0;
-}
-static inline int lpt_iclkip(const struct intel_crtc_state *crtc_state)
-{
-	return 0;
-}
-static inline void intel_init_pch_refclk(struct intel_display *display)
-{
-}
-static inline void lpt_disable_clkout_dp(struct intel_display *display)
-{
-}
-#endif
 
 #endif
diff --git a/drivers/gpu/drm/i915/display/intel_sdvo.h b/drivers/gpu/drm/i915/display/intel_sdvo.h
index d1e1083de037..61edaab85fe8 100644
--- a/drivers/gpu/drm/i915/display/intel_sdvo.h
+++ b/drivers/gpu/drm/i915/display/intel_sdvo.h
@@ -14,22 +14,9 @@ enum pipe;
 enum port;
 struct intel_display;
 
-#ifdef I915
 bool intel_sdvo_port_enabled(struct intel_display *display,
 			     intel_reg_t sdvo_reg, enum pipe *pipe);
 bool intel_sdvo_init(struct intel_display *display,
 		     intel_reg_t reg, enum port port);
-#else
-static inline bool intel_sdvo_port_enabled(struct intel_display *display,
-					   intel_reg_t sdvo_reg, enum pipe *pipe)
-{
-	return false;
-}
-static inline bool intel_sdvo_init(struct intel_display *display,
-				   intel_reg_t reg, enum port port)
-{
-	return false;
-}
-#endif
 
 #endif /* __INTEL_SDVO_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_sprite.h b/drivers/gpu/drm/i915/display/intel_sprite.h
index c33a2808da8c..98caae19f4bf 100644
--- a/drivers/gpu/drm/i915/display/intel_sprite.h
+++ b/drivers/gpu/drm/i915/display/intel_sprite.h
@@ -13,7 +13,6 @@ struct intel_display;
 struct intel_plane_state;
 enum pipe;
 
-#ifdef I915
 struct intel_plane *intel_sprite_plane_create(struct intel_display *display,
 					      enum pipe pipe, int plane);
 int intel_plane_check_src_coordinates(struct intel_plane_state *plane_state);
@@ -25,12 +24,5 @@ int hsw_plane_min_cdclk(const struct intel_crtc_state *crtc_state,
 			const struct intel_plane_state *plane_state);
 int vlv_plane_min_cdclk(const struct intel_crtc_state *crtc_state,
 			const struct intel_plane_state *plane_state);
-#else
-static inline struct intel_plane *intel_sprite_plane_create(struct intel_display *display,
-							    int pipe, int plane)
-{
-	return NULL;
-}
-#endif
 
 #endif /* __INTEL_SPRITE_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_tv.h b/drivers/gpu/drm/i915/display/intel_tv.h
index 0f280f69e73c..a92b63c0a237 100644
--- a/drivers/gpu/drm/i915/display/intel_tv.h
+++ b/drivers/gpu/drm/i915/display/intel_tv.h
@@ -8,12 +8,6 @@
 
 struct intel_display;
 
-#ifdef I915
 void intel_tv_init(struct intel_display *display);
-#else
-static inline void intel_tv_init(struct intel_display *display)
-{
-}
-#endif
 
 #endif /* __INTEL_TV_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_vblank.c b/drivers/gpu/drm/i915/display/intel_vblank.c
index 9752216e03f1..271a7bf633a4 100644
--- a/drivers/gpu/drm/i915/display/intel_vblank.c
+++ b/drivers/gpu/drm/i915/display/intel_vblank.c
@@ -344,7 +344,6 @@ static int __intel_get_crtc_scanline(struct intel_crtc *crtc)
  * all register accesses to the same cacheline to be serialized,
  * otherwise they may hang.
  */
-#ifdef I915
 static void intel_vblank_section_enter(struct intel_display *display)
 	__acquires(display->mmio.lock)
 {
@@ -356,15 +355,6 @@ static void intel_vblank_section_exit(struct intel_display *display)
 {
 	raw_spin_unlock(&display->mmio.lock);
 }
-#else
-static void intel_vblank_section_enter(struct intel_display *display)
-{
-}
-
-static void intel_vblank_section_exit(struct intel_display *display)
-{
-}
-#endif
 
 static bool i915_get_crtc_scanoutpos(struct drm_crtc *_crtc,
 				     bool in_vblank_irq,
diff --git a/drivers/gpu/drm/i915/display/tests/intel_dp_link_test.c b/drivers/gpu/drm/i915/display/tests/intel_dp_link_test.c
index 67c6fe9f1812..66beb2b11a0e 100644
--- a/drivers/gpu/drm/i915/display/tests/intel_dp_link_test.c
+++ b/drivers/gpu/drm/i915/display/tests/intel_dp_link_test.c
@@ -1379,13 +1379,8 @@ static void intel_dp_link_test_exit(struct kunit *test)
 
 static int intel_dp_link_test_suite_init(struct kunit_suite *test_suite)
 {
-#ifdef I915
 	test_ctx.link_caps_ops = &i915_display_dp_link_caps_test_ops;
 	test_ctx.link_training_ops = &i915_display_dp_link_training_test_ops;
-#else
-	test_ctx.link_caps_ops = &intel_display_dp_link_caps_test_ops;
-	test_ctx.link_training_ops = &intel_display_dp_link_training_test_ops;
-#endif
 	prandom_seed_state(&test_ctx.rnd, 0);
 
 	return 0;
diff --git a/drivers/gpu/drm/i915/display/vlv_clock.h b/drivers/gpu/drm/i915/display/vlv_clock.h
index 5742ed3c628d..cf6686da985b 100644
--- a/drivers/gpu/drm/i915/display/vlv_clock.h
+++ b/drivers/gpu/drm/i915/display/vlv_clock.h
@@ -6,33 +6,10 @@
 
 struct drm_device;
 
-#ifdef I915
 int vlv_clock_get_hpll_vco(struct drm_device *drm);
 int vlv_clock_get_hrawclk(struct drm_device *drm);
 int vlv_clock_get_czclk(struct drm_device *drm);
 int vlv_clock_get_cdclk(struct drm_device *drm);
 int vlv_clock_get_gpll(struct drm_device *drm);
-#else
-static inline int vlv_clock_get_hpll_vco(struct drm_device *drm)
-{
-	return 0;
-}
-static inline int vlv_clock_get_hrawclk(struct drm_device *drm)
-{
-	return 0;
-}
-static inline int vlv_clock_get_czclk(struct drm_device *drm)
-{
-	return 0;
-}
-static inline int vlv_clock_get_cdclk(struct drm_device *drm)
-{
-	return 0;
-}
-static inline int vlv_clock_get_gpll(struct drm_device *drm)
-{
-	return 0;
-}
-#endif
 
 #endif /* __VLV_CLOCK_H__ */
diff --git a/drivers/gpu/drm/i915/display/vlv_dsi.h b/drivers/gpu/drm/i915/display/vlv_dsi.h
index ff349b5876c2..edf6b9ce2ece 100644
--- a/drivers/gpu/drm/i915/display/vlv_dsi.h
+++ b/drivers/gpu/drm/i915/display/vlv_dsi.h
@@ -11,21 +11,8 @@ struct intel_crtc_state;
 struct intel_display;
 struct intel_dsi;
 
-#ifdef I915
 void vlv_dsi_wait_for_fifo_empty(struct intel_dsi *intel_dsi, enum port port);
 int vlv_dsi_min_cdclk(const struct intel_crtc_state *crtc_state);
 void vlv_dsi_init(struct intel_display *display);
-#else
-static inline void vlv_dsi_wait_for_fifo_empty(struct intel_dsi *intel_dsi, enum port port)
-{
-}
-static inline int vlv_dsi_min_cdclk(const struct intel_crtc_state *crtc_state)
-{
-	return 0;
-}
-static inline void vlv_dsi_init(struct intel_display *display)
-{
-}
-#endif
 
 #endif /* __VLV_DSI_H__ */
diff --git a/drivers/gpu/drm/i915/display/vlv_dsi_pll.h b/drivers/gpu/drm/i915/display/vlv_dsi_pll.h
index f26e31a7dd69..71e4ef4d36ce 100644
--- a/drivers/gpu/drm/i915/display/vlv_dsi_pll.h
+++ b/drivers/gpu/drm/i915/display/vlv_dsi_pll.h
@@ -31,22 +31,8 @@ u32 bxt_dsi_get_pclk(struct intel_encoder *encoder,
 		     struct intel_crtc_state *config);
 void bxt_dsi_reset_clocks(struct intel_encoder *encoder, enum port port);
 
-#ifdef I915
 bool bxt_dsi_pll_is_enabled(struct intel_display *display);
 void assert_dsi_pll_enabled(struct intel_display *display);
 void assert_dsi_pll_disabled(struct intel_display *display);
-#else
-static inline bool bxt_dsi_pll_is_enabled(struct intel_display *display)
-{
-	return false;
-}
-static inline void assert_dsi_pll_enabled(struct intel_display *display)
-{
-}
-
-static inline void assert_dsi_pll_disabled(struct intel_display *display)
-{
-}
-#endif
 
 #endif /* __VLV_DSI_PLL_H__ */
-- 
2.47.3

