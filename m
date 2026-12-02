Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD44606A338
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F/JdYALD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5581810E6AC;
	Wed,  2 Dec 2026 23:46:55 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F7BC10E6AC
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:46:49 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso3067165f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 15:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796255207; x=1796860007; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1uE5MWLiFgtEL+pihryVdQm30mMouNFhk/jzGTf7CGg=;
 b=F/JdYALDXBIriXiSVixxUxpHaBg34YDH5hEzF1OouOHsPb8NK6JtHtens2SrCvBayZ
 0JnJeBONSOwsrHhvVFOGP9DoL/kghk1NNI5rvNgVfor37gw93mchK80wlYbSy1UT7Agr
 IRiRumRpAXBD1UKuH93YC9kmPYxOiERDKN5wJzQwOi3z0feEg7X8//qLMu/n0gCXh9kj
 J9GrIpLLzzmd/jGCfhHbb4cto4ZXiNurxPa14FoJyDz3OfQRouWoOncaZ1PDSD9zC7lx
 5lusybRleRfw1lLqGEGBJZGWmqZgfln4ty21H1eMTyaVGAKSIYeXWnLtHYk8ky5qNWax
 E+yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796255207; x=1796860007;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1uE5MWLiFgtEL+pihryVdQm30mMouNFhk/jzGTf7CGg=;
 b=M4BH44BCw/7EKL+X5toZNVYuZbEgqtAVEmFzrAiC0jJykMWK/UP6pqUXWMKJ1T6s33
 jX7dBOF9lMFRLdt3G3xOjzu8hvCY55e5Vle/CFCqcw4ZfUP00PLo+Jw/iZjrFlXX7Z7T
 R+kIAZW3TgeNzic2Fxw0zJYqbg8MUT2NqLYq6uEdnJuF8/x5MoStsj+1JKGUtKyFVtFz
 4Jvdb2vr0caeIFkJFJC22D41Qq/mrK+axYYWWfGZcp3YIaDTRxv0wy5OxUyUowntfqxT
 WeSMUa4VY2xBJNxFmmRkKnp/M/pptKB5ydSMfPI0bxn4PP80fxT0+lJUtfjpxZAYDm/4
 Fp2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFsjrChytSAM3vq60iqkybj8BFB6bMwVLbzcULoAiBSDDPqKXXseOl5rz2HADqRPjCLB7g6RTwyHuo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+0Qlot1U9i/9h1dNQMCxnGWjx18Z760HPiFDBW9zXV/TR3W/yw
 FqmHuWfoKC4D+ItqnHSEq7fcvdMRhdXWe+hEqTrQAP9Zt4Bu7euDkMw=
X-Gm-Gg: AZFdTZeEuibLiW9H17JkGJsOZMNu2otHF/f0SjNunHfAFKwoREhlDVKX2nGJZsQNkJt
 HwEUJ5Q7nboCVQx1Ui9M1IMULBZG/Ot3nN6iKcm2vkFVPGB8CvGOLgoLAtOxPR8Xhv+ywj3twqS
 qSuQFOtb9cTeXAg1Eu5ZKsvZ/Sq261/gViVwvv0QNCbAPxmz1ADyJqIG+ZsVDr5BYWUzFVvKkEU
 IVF6h7jtop9YZRD0XrcJoc11GyKKQutI3WC6ZP4ndQcA/00M25awBZVwl5Kb4GrDFnD63sIxiE+
 LLuGtRsZ4ohxtDzBR8/SbbpkvbAjrRli/MtYxhn/ODtuUFBFIXO5LFheHxKL7OlGHDds8x6sAbT
 jyXCHnzQ/n0l/MAlXJbldMJutIdTsAHO3PY+j25KwBQetU8uXUQ4if3q94m2JdcjwNg1sSIpIlg
 e59LYPmnfq+p4AS1XFQEFOoF0D/5v69ZcjbQqfMPJ2037EHD8NUlN340et/efx9e2t3C4YozUKp
 j6fpnOaycQoWmTjzg/20pe692l6XgvIs/GYCcvn7dLJWZTUOilu1PAXPJQeBX6oZhkJfNeueT2v
 /HnB4ZvbJWLe37jn3dWDhCh8bvu1wfAACta0kSn7sVdZJ5mSGk1xQO+InJ3IX/q0+Z0K3g9rfau
 00kZ5KtEi4ls0TSA=
X-Received: by 2002:a05:6000:22c2:b0:4ad:5e91:8fcb with SMTP id
 ffacd0b85a97d-4ad5e918ff5mr95387009f8f.25.1796255207244; 
 Wed, 02 Dec 2026 15:46:47 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:46:46 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
 Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 00/11] drm/msm/dp: fix DisplayPort hotplug, link training,
 PHY lifecycle, and external HPD
Date: Thu,  3 Dec 2026 00:46:29 +0100
Message-Id: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On platforms with a native DisplayPort connector using direct HPD
interrupts, DisplayPort initializes on cold boot, but physical cable
unplug and re-plug cycles leave the display blank even though link
training and stream enable callbacks report success. Platforms using an
external HPD bridge (such as USB Type-C AltMode or display-connector
with hpd-gpios) also fail link-rate/lane downshifting, EDID unplug
checks, AUX resets, and branch dongle disconnect checks because internal
HPD state registers remain disabled.

This series fixes the underlying PHY lane setup, DPCD link-info caching,
SST training-pattern handover, link maintenance completion/stream
handling, external-HPD state checks, and HPD / sink_count / runtime-PM /
PHY / EDID state tracking issues:

1. Configure PHY voltage swing and pre-emphasis across all active lanes
   and refresh lanes/link_rate in msm_dp_ctrl_set_vx_px().
2. Zero out cached link_info in msm_dp_panel_read_dpcd() so re-plugging
   a different sink does not reuse stale rate, use_rate_set, or
   capability flags.
3. Avoid redundant back-to-back link training in
   msm_dp_display_prepare_link() and keep DP_TRAINING_PATTERN_SET active
   until msm_dp_ctrl_on_stream() is ready to switch REG_DP_STATE_CTRL to
   DP_STATE_CTRL_SEND_VIDEO.
4. Guard msm_dp_ctrl_push_idle(), reinitialize ctrl->video_comp, keep
   training pattern active until stream clocks are enabled in
   msm_dp_ctrl_link_maintenance(), disable the stream pixel clock if
   waiting for video ready fails in msm_dp_ctrl_on_stream(), and
   serialize stream enable/disable under dp->plugged_lock.
5. Use asynchronous pm_runtime_put() on HPD unplug/notify paths called
   from msm_dp_display_irq_thread() to avoid a synchronous disable_irq()
   self-deadlock in msm_dp_pm_runtime_suspend().
6. Track drm_dp_read_sink_count_cap() in link->has_sink_count, keep
   sink_count and prev_sink_count synchronized across plug and unplug,
   and reset sink_count if msm_dp_display_process_hpd_high() fails.
7. Keep dp->plugged, AUX transfer enablement, and runtime PM references
   balanced across plug, unplug, detect, prepare_link, and branch dongle
   downstream plug/unplug notifications.
8. Track link preparation via dp->prepared under dp->plugged_lock and
   keep the DP PHY initialized across msm_dp_display_unprepare() and
   system sleep while a sink remains plugged in (removing now-unused
   msm_dp_ctrl_reinit_phy()).
9. Re-read EDID on demand in msm_dp_display_get_modes() when
   edid_blob_ptr is NULL (e.g. after DRM_FORCE_OFF).
10. Track internal HPD block enablement via msm_dp_aux_is_hpd_enabled()
    so external-HPD platforms do not abort link-rate/lane downshifting,
    EDID reads, AUX resets, or branch dongle disconnect checks on
    disabled internal HPD status, while keeping msm_dp_bridge_detect()'s
    !priv->plugged && !ret guard unconditional so USB Type-C connectors
    using drm_aux_hpd_bridge stay disconnected until AltMode mux and
    orientation setup notify HPD.
11. Dispatch DP_DP_IRQ_HPD_INT_MASK to msm_dp_irq_hpd_handle(), skipping
    sink requests when mainlink clocks are off and emitting bridge HPD
    notifications on branch DS_PORT_STATUS_CHANGED events (kept at the
    end of the series so it can be dropped if superseded by in-flight
    DRM_CONNECTOR_DP_IRQ_HPD changes).

Changes in v3:
- Patch 4: serialize msm_dp_display_enable(), msm_dp_display_disable(),
  and msm_dp_display_atomic_disable() under dp->plugged_lock so stream
  bring-up and teardown cannot race with msm_dp_ctrl_link_maintenance(),
  and disable the stream pixel clock in msm_dp_ctrl_on_stream() if
  msm_dp_ctrl_wait4video_ready() fails.
- Patch 6: reset dp->link->sink_count to 0 if
  msm_dp_display_process_hpd_high() fails after reading link caps.
- Patch 7: re-run msm_dp_display_process_hpd_high() in
  msm_dp_hpd_plug_handle() when dp->plugged is already set with
  sink_count == 0, reset dp->link->has_sink_count on initial plug error
  unwind, check dp->plugged and sink_count before
  pm_runtime_resume_and_get() in msm_dp_display_prepare_link(), check
  live drm_dp_read_sink_count() and clear downstream sink state in
  msm_dp_display_is_dongle_plugged() when a downstream monitor is
  unplugged from an attached branch dongle via external HPD or detect(),
  and require dp->plugged in msm_dp_display_enable().
- Patch 8: track link preparation explicitly via dp->prepared under
  dp->plugged_lock so msm_dp_display_unprepare() skips link teardown and
  runtime PM put when prepare_link() did not bring up the link, and
  msm_dp_hpd_unplug_handle() does not call phy_exit() while the PHY is
  still powered on.
- Patch 10 (new): track msm_dp_aux_is_hpd_enabled() and check
  drm_dp_dpcd_read_link_status() <= 0 in msm_dp_ctrl_on_link() so
  external-HPD platforms (USB Type-C AltMode, display-connector with
  hpd-gpios) properly downshift link rate/lanes, reset AUX, and handle
  branch dongles without breaking USB-C cold-boot ordering in
  msm_dp_bridge_detect().
- Patch 11 (was 10): reuse msm_dp_display_clear_downstream_sink() in
  msm_dp_display_handle_ds_port_status().
- Link to v2: https://lore.kernel.org/r/20261127101417.24303-1-gianfranco.mariotti94@gmail.com

Changes in v2:
- Add Jens Glathe's Tested-by on unchanged patches 1, 3, and 5.
- Patch 1: clarify commit message regarding persistent ctrl->phy_opts
  staleness on link maintenance and update Fixes tag to 937f941ca06f.
- Patch 2: zero out the entire link_info struct (rate, use_rate_set,
  and capabilities) before parsing DPCD.
- Patch 4: drop redundant msm_dp_ctrl_configure_source_params() call,
  guard msm_dp_ctrl_push_idle() and training-pattern clear with
  stream_clks_on, and update Fixes tag to 8ede2ecc3e5e.
- Reorder and split HPD changes (was patch 7) into four focused patches
  (patches 6-9).
- Patch 10 (was 5): move to end of series, guard with link_clks_on and
  dp->plugged, and handle branch DS_PORT_STATUS_CHANGED with
  non-reentrant drm_bridge_hpd_notify().
- Link to v1: https://lore.kernel.org/r/20261121214105.32596-1-gianfranco.mariotti94@gmail.com

Testing:
Hardware-tested across cold boot, unplug/re-plug, monitor swap (4K60
native DP and DP-to-HDMI branch adapters), connector DPMS/off cycles,
and IRQ_HPD link-retrain cycles on:
- QCS8275 (Monaco, SECO F86 SMARC): 4-lane native DisplayPort with
  internal HPD.
- QCS6490 (SC7280, SECO E81 SMARC):
  - Direct 2-lane DisplayPort + USB3 and direct 4-lane DisplayPort over
    the QMP USB3+DP Combo PHY with internal HPD (dp_hot_plug_det) and
    with external GPIO HPD (display-connector hpd-gpios).
  - USB Type-C DisplayPort AltMode via pmic_glink_altmode
    (drm_aux_hpd_bridge) and gpio-sbu-mux (SECO G15 carrier).
All tests were run on v6.18 + the FROMLIST DP HPD/MST series (Qualcomm
Linux / QLI 2.0), then forward-ported and build-tested against msm-next.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

Gianfranco Mariotti (11):
  drm/msm/dp: configure voltage swing and pre-emphasis for all active
    lanes
  drm/msm/dp: reset cached link_info before reading DPCD capabilities
  drm/msm/dp: keep training pattern active until stream video is ready
  drm/msm/dp: reinit video_comp and guard stream state on link
    maintenance
  drm/msm/dp: avoid synchronous runtime PM put from HPD IRQ thread
  drm/msm/dp: track DP_SINK_COUNT capability and sync prev_sink_count
  drm/msm/dp: fix HPD plugged, AUX gate, and runtime PM tracking
  drm/msm/dp: keep PHY initialized while plugged across link unprepare
  drm/msm/dp: re-read EDID on demand in get_modes when blob is missing
  drm/msm/dp: guard internal HPD state checks when external HPD is used
  drm/msm/dp: dispatch native IRQ_HPD directly to
    msm_dp_irq_hpd_handle()

 drivers/gpu/drm/msm/dp/dp_aux.c     |  13 +-
 drivers/gpu/drm/msm/dp/dp_aux.h     |   1 +
 drivers/gpu/drm/msm/dp/dp_ctrl.c    |  62 +++---
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |   1 -
 drivers/gpu/drm/msm/dp/dp_display.c | 299 +++++++++++++++++++++-------
 drivers/gpu/drm/msm/dp/dp_link.c    |  26 ++-
 drivers/gpu/drm/msm/dp/dp_link.h    |   2 +
 drivers/gpu/drm/msm/dp/dp_panel.c   |  20 +-
 8 files changed, 310 insertions(+), 114 deletions(-)


base-commit: d024361c631b3f020a26c07d683e5103404b0fbf
-- 
2.25.1

