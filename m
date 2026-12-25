Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694CC606A321
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0lNBmZ+z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CC7210E7FB;
	Fri, 25 Dec 2026 23:29:50 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E46D310E884
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:29:44 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so26474185e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241383; x=1798846183; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AirZzyB4m7I7tkD3ShNDBHJhmMDWYQdKEaVN0Ww2KoQ=;
 b=0lNBmZ+zMxtCQ/pMrwOD5ii87tg132CB1UAQsBT1USRh3hu+uxS3Uu0CTzEeM0Nwbh
 2YgL7Fil0KZtjVMCHpiasH3limUMASn9kcYClWhW9DiPaiTNR6GmZeuD1ZEBc8nRAyn+
 VwPKBsQGTlu5469EZjxC6OHI2xNMxCE2jac+QVK0fsfinXaMfnf08cJOp0m7Wo+4DVwV
 VZdcA41yRT4JYm47BvwNHlLkQSi+PrtDgggkE37JZzBxq74rnBFEdgq6+h0y2/BE4RfX
 kycnnUu4T0AQpzy0Qi3Oh3iYohs3jS/EIu+Bdgtvx93WJVfT46UXD0JGSvTTqRbN5fg6
 YLbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241383; x=1798846183;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AirZzyB4m7I7tkD3ShNDBHJhmMDWYQdKEaVN0Ww2KoQ=;
 b=ZzmnlK7GNQMH2IOz8h+O3TbHF2f08KMpenuhGXDZzTuNgZ6wDQWykceX5Fx4inepSh
 LwExW/qOOQcKOn4ipBGpS6EcF25BfugFhVa0jWQSDd6zm3NujgwqdX4lZJp1gcvZ+5c2
 HvrshwXLf+PvKfbOnW/o+czkE6vaWomalVXFBPhVjo/6DLc83HnS0jUndErI7FWSc6Eh
 oOSQR3P0rW5648kCdwTYEFzQHnxCjQcoqop1iJOFnIgOVjUIGqNTmAgQsT0C/j9YPY+3
 QPJVgu76XyUozJjhj59CWuKwaSG5RtRwihZriE3CzVB4zIowIGCJS9z0alJNa3VO80hA
 buWg==
X-Forwarded-Encrypted: i=1;
 AL+hErFwjMA5mzV1KiXQcV/iF0/GJRCp2KRnQd/L34JNxSZn/44RiWUjDivawNdBUIb9JjQQYMa7OmU07rQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHbiE7el+SjdDpVePxj3fENzdQcMaRMzKHq/Nws8w92lHedgGzz
 6QQgekJswrqB4BU9fltt0OOlHbP/Rc/K37bMKzZOjkAC3iD2y+SHzvk=
X-Gm-Gg: AZFdTZedo7HJ4aLzFy97pZ5aGVdRjeQlRZYK82Yu5Gn5M/98FCTmat6zHXAPcv6SwB9
 NyiD4WvOy2PVpkpoGYaBE2JTmNj2ueuGh8LtYxYpbjdwR15UQxYBiBPYgWZyqeq3c+aC1ynGZ1E
 a802SjM7QeVEfW/EXB3ebEnyh/ieGYNCuD48zr0mGeHBn7KCp2aMCF/RfxnbQIr6AQmRYFNR+2h
 46OyJE5e+RHdQaN+dllK5f0Mm9zXXK2kzl8Wb8oyC1hfjGJOujJr5+xIY/qRtO9gboYtwqrBTBT
 2sYrxo62r7Nll/i3J6Ar81kPVNSesSm7qKWkeWzND7YDgWvrm9pgYi5ssHAnauH1YRsoSqk3tzw
 mY87kUtlhyaskBHuMLAWAXlQPJB08YDvhLpuQzxgGs+LDk5zCeSpke+CwU3PtJFSVPLo2iZZbrD
 1SgrQFBB6s2A7I/p6x2DHlwn6iQqnM075ymho9ocll7W2K3YM/WlJPu4ojy5cyrP8TVpp6SxUln
 ZjrdY0qE8bfqXCLZRWALONYKg2FEnvIL3v8+vRn+w69Aw17zEeCMO0XMuHgsADr9rxz8FIjgcRx
 RgTYFXZYmPlMAjK+dSEKMicSMTTBML4RvWpw3bHgjrJZeJUuumk3Vi1vyxHKktx8QIEkAKp010g
 T4OZCfIXbUElUBc2ThA==
X-Received: by 2002:a05:600c:4e0c:b0:4bd:d38b:41fb with SMTP id
 5b1f17b1804b1-4bdd38b448cmr212117005e9.30.1798241383279; 
 Fri, 25 Dec 2026 15:29:43 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:29:42 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 Stephen Boyd <swboyd@chromium.org>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 0/6] drm/msm/dp: fix HPD state tracking, PHY lifecycle,
 and external/IRQ HPD
Date: Sat, 26 Dec 2026 00:29:30 +0100
Message-ID: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is the second half of the DisplayPort hotplug and external-HPD fix
series (split from the 11-patch v3 submission as suggested by Jens
Glathe), based on "[PATCH v4 0/5] drm/msm/dp: fix link training, stream
state, and HPD IRQ deadlock".

It covers DP_SINK_COUNT tracking on non-branch monitors, HPD / AUX /
runtime-PM balance across plug/unplug/detect and branch dongles, keeping
the DP PHY initialized across link unprepare while a sink stays plugged
in, on-demand EDID re-reads after DRM_FORCE_OFF, guarding internal HPD
register checks on external-HPD platforms, and dispatching native
IRQ_HPD short pulses directly.

Changes in v4:
- Split out from v3 patches 6-11 and rebase onto msm-next (b1aa8624ea18)
  on top of part 1.
- Drop hunks already addressed in msm-next by commits c354a5ff0cef,
  316f1496d730, and 1356a1657bf6.
- Patch 2 (was 7): clear trained link_params on downstream sink
  teardown, re-check dp->plugged and sink_count before stream enable,
  hold dp->plugged_lock across the branch dongle disconnect check in
  msm_dp_bridge_hpd_notify(), and use async pm_runtime_put() on error
  paths holding dp->plugged_lock.
- Patch 3 (was 8): use upstream msm_dp_display->link_ready instead of
  adding dp->prepared, keep the eDP PHY initialized across unprepare,
  pulse phy_exit()/init() in msm_dp_ctrl_deinitialize_mainlink(), and
  unwind phy_power_on() if enabling mainlink clocks fails.
- Patch 5 (was 10): read internal HPD enablement and live status under
  aux->mutex via msm_dp_aux_get_hpd_status(), and also gate the
  internal-HPD fast path in msm_dp_display_is_dongle_plugged().
- Patch 6 (was 11): remove the dead ISR_IRQ_HPD_PULSE_COUNT branch from
  msm_dp_bridge_hpd_notify(), clean up downstream sink state on
  process_hpd_high() errors, and update connector->status and
  epoch_counter before sending hotplug events on DS_PORT_STATUS_CHANGED
  and DP_TEST_LINK_VIDEO_PATTERN.
- Link to v3: https://lore.kernel.org/r/20261202234640.9379-1-gianfranco.mariotti94@gmail.com

Changes in v3:
- Patch 1 (was 6): reset sink_count if process_hpd_high() fails.
- Patch 2 (was 7): re-run process_hpd_high() when plugged with
  sink_count == 0, check live sink_count on dongle unplug, and require
  dp->plugged in msm_dp_display_enable().
- Patch 3 (was 8): coordinate unprepare and unplug under
  dp->plugged_lock so phy_exit() is not called while powered on.
- Patch 5 (was 10): new patch guarding internal HPD status checks when
  external HPD is used.
- Link to v2: https://lore.kernel.org/r/20261127101417.24303-1-gianfranco.mariotti94@gmail.com

Changes in v2:
- Split v1 patch 7 into four focused patches (patches 1-4 here) and move
  the native IRQ_HPD patch to the end of the series.
- Link to v1: https://lore.kernel.org/r/20261121214105.32596-1-gianfranco.mariotti94@gmail.com

Tested on:
- QCS8275 (SECO F86 SMARC): 4-lane native DP with internal HPD.
- QCS6490 (SECO E81 SMARC): 2-lane and 4-lane DP over QMP combo PHY
  (internal HPD and GPIO HPD), and USB Type-C DP AltMode via
  pmic_glink_altmode.

Depends-on: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

Gianfranco Mariotti (6):
  drm/msm/dp: track DP_SINK_COUNT capability and sync prev_sink_count
  drm/msm/dp: fix HPD plugged, AUX gate, and runtime PM tracking
  drm/msm/dp: keep PHY initialized while plugged across link unprepare
  drm/msm/dp: re-read EDID on demand in get_modes when blob is missing
  drm/msm/dp: guard internal HPD state checks when external HPD is used
  drm/msm/dp: dispatch native IRQ_HPD directly to
    msm_dp_irq_hpd_handle()

 drivers/gpu/drm/msm/dp/dp_aux.c     |  25 ++-
 drivers/gpu/drm/msm/dp/dp_aux.h     |   1 +
 drivers/gpu/drm/msm/dp/dp_ctrl.c    |  69 +++---
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |   1 -
 drivers/gpu/drm/msm/dp/dp_display.c | 333 +++++++++++++++++++---------
 drivers/gpu/drm/msm/dp/dp_link.c    |  26 ++-
 drivers/gpu/drm/msm/dp/dp_link.h    |   2 +
 drivers/gpu/drm/msm/dp/dp_panel.c   |  19 +-
 8 files changed, 329 insertions(+), 147 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
prerequisite-patch-id: ff8f1facf50d942a4c877ea37f7eb3b3f42bb3ac
prerequisite-patch-id: 963107f3af14be379c7b8f369a94162d3a6fb419
prerequisite-patch-id: 3e763e31e8a6df9144c8833fa96b816f944ae49b
prerequisite-patch-id: a851ce24ce32eb023556c6d4783e1e469c515952
prerequisite-patch-id: b449a4d39b68aa5b75c2b711f843660155dc1824
-- 
2.50.1
