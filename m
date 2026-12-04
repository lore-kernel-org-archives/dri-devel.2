Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B45606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jyZoq23Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA6FE10E662;
	Fri,  4 Dec 2026 10:11:50 +0000 (UTC)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CEFB10E662
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 10:11:45 +0000 (UTC)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f04b676219so5958055ad.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 02:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796379105; x=1796983905;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Tk3SFwY8FVSKfTlcpyVRLH7rNluSyiMT93gQ500HJZA=;
 b=jyZoq23Z53+oVPa9qtlK/N0aJ+mJ1+He/FvtG9dIz3E6lR+ufkhct5LP8AryXXbbwb
 lfS5z+ThD5SwEnWmcEEM7Vtyp4Ab/fktpk+Q8SZFZIt0aSw1xObIqJtrjUrHBSxpKdaF
 OdhBzjaF0uUse6NIDlweEX1lfNvmqZiYzmIWo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796379105; x=1796983905;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Tk3SFwY8FVSKfTlcpyVRLH7rNluSyiMT93gQ500HJZA=;
 b=Ta2Z1Wv5H50aTHPUPenbCTreYy3IU86RYlwOOFqDEsml4CwyT8KeHpsvm25cj2wg7S
 1Hkali5sUjZ6o34LNxrrYE4RdvBdNyd4/22waFk2P/L6ncUzqIZcn6XXNyybcBkv5/EC
 o4fFIDtUtQojYh4zMGRAHk1v53OYGm+bJB3JOQPIqd8gruKicm0BmCXuJQRLsm3/p3qg
 Z9WN9Q3QJLy2NwOMvDad/5HC1/fCaGIie/TEaPqZ0ua+Qn3WeG4EbZXj/D5/oscGvwZf
 Vum+pFmDVSzLRZ94e4oElXnivTwlzOQm5dOWgB2GdhwHq0TFM05pcudDT3WyE/94IOHJ
 YEDg==
X-Forwarded-Encrypted: i=1;
 AL+hErGU1kUvfZ/WmU+5IebMA2I7fg75EkwPBuwMe/SIq6nFofQCvCF+Kd4KkV/DSSPoOYwrJvOWSTNjIJA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/SQjk13/bOHH5kIR4VFz3hw4BRzwGkQAgHFYBquI+pAELDOEyw
 wOBCBW+5VP4ze0iXtYwVbMbkPjH6lSm+EXb6P8snJCWgoASsgUth9nqmfvw9gDjT8w==
X-Gm-Gg: AZFdTZcVeYeV/4B1wlBZJArliQ60h4xUhLjSAjSvukpnLEgIxRAFXxVhlTHIpgp/JLH
 O7Vlj17+POvoRFrS2V3V2nCo/K/V2Hsg6J3OXDkLVsAPQQwDZOnIn6nt0RQn/jOn4ysf1lo09X5
 JomsTaiTSQDTmCYFo3HodjjmX+7yWV/SSyImE5NAZ1YoiS05wu0snj9OOfe85ejhvE2gdlUtDVm
 /5HoE0k9JKgyyljiaIAhtgNP0LbUJcqjDMj85qu7Chk+42ccj8sGrloDV3lTFaToMK8cAFMIFhe
 62mnDwvDTZ8QHKNKiS10b5/SfaWSdx7MfzRRDDOJ8GxWiiWvfOvBOb1XHq4w0DZWBIcSQmfqwa8
 uScrT6R1mN9K1gwIImUCw50qfH+L3q14aNc3sQ306LAsMch/2xjpdFIZHABLyA1NMTC/bWp+Edy
 m85ri9t8yPuCkSn6SDvcSqyQVj5RgltrXwa5W/v69xUnPpIyrNkrdvYEuaHl9nT3WkuK72mH1aj
 UACghMFifoXJ4i1AzOIjLCsm7o6kzYb/Q6L4ur2qrPqijdO9p5v5Gr4wJoN9hpU5lr1D3VW+Kry
 FAjtq/s+zBk/O9+hSG0EkQ2NeQ3c/MMfZ5fT+D+PCpgpOW5mkhmujTzlo4dYonfHbF2tXGgJzmk
 fd6yoZnZgyZ/gcFVRsX77CQ==
X-Received: by 2002:a17:902:d585:b0:2f1:73d2:801 with SMTP id
 d9443c01a7336-2f1ba15d6eemr15175065ad.29.1796379104943; 
 Fri, 04 Dec 2026 02:11:44 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com
 (123.142.199.104.bc.googleusercontent.com. [104.199.142.123])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791c0e3sm8847665ad.33.2026.12.04.02.11.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 02:11:44 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Subject: [PATCH 0/2] drm/bridge: Drop redundant drm_edid_valid() check in
 bridge_connector
Date: Fri, 04 Dec 2026 18:11:18 +0800
Message-Id: <20261204-drm-bridge-edid-valid-v1-0-dbce73cc6f00@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMeREmsC/yWMywqDMBBFf0VmbSCG+KC/UlwkmbEdsbZMrBTEf
 3esmwuHyzkbZBKmDLdiA6GVM79nhaosID3D/CDDqAzOuqZy1huUl4nCqA8ho1nDpGtbn1Ksu9o
 PAdT9CA38+3fv/cX5G0dKyxmDfT8ACYhRJHkAAAA=
X-Change-ID: 20261204-drm-bridge-edid-valid-074ccb5854fa
To: Jani Nikula <jani.nikula@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_bridge_connector_get_modes_edid() currently re-runs drm_edid_valid()
on the struct drm_edid returned by drm_bridge_edid_read().

The drm_edid_read() family already filters out invalid extension blocks
from an HF-EEODB EDID, and rerunning drm_edid_valid() rejects the valid
filtered EDID, leaving the connector with no modes.

Patch 1 fixes nxp-ptn3460, the only bridge driver returning an
unvalidated EDID from drm_edid_alloc(). It also fixes its temporary EDID
buffer leak.
(Note on anx7625: it validates via drm_edid_is_valid(), and another
patch is converting it to drm_edid_read_custom():
https://lore.kernel.org/all/20261116023740.2257699-1-anx-upstream@analogixsemi.com.cn/ )

Patch 2 drops the redundant drm_edid_valid() check in
drm_bridge_connector_get_modes_edid() and documents the validation
requirement for @edid_read callbacks.

Signed-off-by: Fei Shao <fshao@chromium.org>
---
Fei Shao (2):
      drm/bridge: nxp-ptn3460: Validate EDID and free buffer in edid_read
      drm/display: bridge_connector: Drop redundant drm_edid_valid() check

 drivers/gpu/drm/bridge/nxp-ptn3460.c           | 5 +++++
 drivers/gpu/drm/display/drm_bridge_connector.c | 4 +---
 include/drm/drm_bridge.h                       | 9 +++++----
 3 files changed, 11 insertions(+), 7 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261204-drm-bridge-edid-valid-074ccb5854fa

