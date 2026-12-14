Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB6A606A698
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aA7sAIgj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 300E989907;
	Mon, 14 Dec 2026 08:16:47 +0000 (UTC)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8A2610E9C7
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 08:16:41 +0000 (UTC)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so1389017b3a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 00:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797236201; x=1797841001; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kaVowuzfZBgVvzf4KglZ6nhYO8uPvq3Xo580qYcja2U=;
 b=aA7sAIgj/Iw1KhJIQbSXusTJ3xKhTJa9NtG11nOZieAM3her1q/2sjOP65vUSscd2L
 0hZPan9l4wcW67Ikep/IL/DSPcOfjluQ3vYpwO05xxY1+LnuC4sIxxcF0Nxv3JbtBrd1
 vgvJgNwtCXgrNPfUqWRfGBSMj2b9yIjqh2QF7N40+7WR7EfWXN/AhHkoqmbn0XikX1PE
 GDyr6DRQeB71GXMNO4valsJZym3E1X6yq7r4KoDoSs76tUABw4H1/wHkxojMtrzHq6y2
 Gn6b9kkxfp+4jIu+2UbPzl/OoDa7j8smB6KpCVagMGnefeGwyeLDkZvtFCjopw1ql8kn
 vp4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797236201; x=1797841001;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kaVowuzfZBgVvzf4KglZ6nhYO8uPvq3Xo580qYcja2U=;
 b=jBCVOLggBVznYcHHD66W64e3CZOjI+yKOnHTJBEIS0x+imM1/ucx9cy5+d7nvitoqM
 QhPxTUyMRFTSah5pVonj7Bomnt7iGxvkuLPkeBP49Fat6DLDHsP1eevHL/2rA5T169N6
 47F6JuIPNC85MWJnT2yKdgndloNU8UWaWNI5zh7PXf/rkF77Q3IHSSj+eWjem10MSjCF
 4cO95MynnXN8jvbwaCHRR9MkFKoEE/g/tMYmPfa/28nq6AL0WYUIp1b7l6SJ2r6tNbdm
 rGx2nOmQxPdcb6OInA4uTE/bdhW1iY1JBzgOo4G892Zu4k6o2OCKdJlnAe0RdVoq1wm9
 x2Ag==
X-Gm-Message-State: AB4q+uGeagaw1WmxJFz+J4/xmoFnQd6LcpOHcovQIjmHJ3M3YXTiPUAo
 Sdmu3PEapSjMAGoCexgkvn/ndTTG2uspwKeFfr4wLt4CLymCllD0gqamgAZeR8TyH70=
X-Gm-Gg: AZFdTZdpkJvsd8+eY4tKGCeA1ReK17u1T4N98Ng3+FqB3WURgMyGzpSydzpGi0L/OI1
 CPheODEQDBCNDBaasIV8slbxjR4f9CNyWotrQkbB9WZZab42mNOulZG2l1cj+lwG/lH+plE0NlG
 0V4mavg0besygivTgg0yAJgxvrSXWXQc2dA/jHZmEKHLUMdFVmkRsOCyokS5buNX0Go8Lz1GTWe
 jrd97f+LGWTtqFwuWtvOJ3fGM6OD4aNv63VTAZgKI8Ot4QnjnpLQpUHS+c5NqrrkPfSBoV1mBgM
 L5v9XOG+I8ycft9TtgSHo9dv8Arh72vuQsumh+EBPw52JcBHJE//3+Ueu+qdC1t3RCWphiPIg8X
 1HqYLVrQyOKO9BLB2XGHnA0XHPlyX+W+SZSiabMITTmWci64CSVh2AOycEngtpC3ZFOvK0o4TrB
 DH5pVU5yQ8td27xs1LzfzBsMiMdpAwBkN2rX7tWWJp+UyRA6nclX+KifIEJiG7WQA9KFtPOwN/G
 RD9C1MreQaqjIHohteAYM0V77VD+NJLyirjFJNmJY97NKF0jP8IxCh/2C+qMPHbdLCTPsBcceKH
 jFGSfowxAKaoWMdOva/lCLvsaSkRBe3eOxJQsawNFQ0uI/Jat6hJXuDAykqEC6L6
X-Received: by 2002:a05:6a00:ba02:b0:8e0:bb65:66fc with SMTP id
 d2e1a72fcca58-8e981d21482mr4122933b3a.4.1797236201148; 
 Mon, 14 Dec 2026 00:16:41 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea4574d6dbsm2956478b3a.55.2026.12.14.00.16.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 00:16:40 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Subject: [PATCH v4 0/2] drm: prefer the highest vrefresh native mode for
 adaptive sync panels
Date: Mon, 14 Dec 2026 16:16:29 +0800
Message-Id: <20261214081631.1543137-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some eDP panels expose several fixed modes of the same resolution with
different refresh rates while the EDID preferred timing is not the
highest refresh rate one. Anchoring the pipe on the low refresh rate
clock family turns every refresh rate switch into a full modeset with a
visible flicker, also after resume.

Patch 1 adds an EDID quirk that promotes the highest refresh rate mode
of the preferred mode's resolution to be the preferred mode. Patch 2
anchors the VRR pipe of quirked panels on the highest refresh rate
fixed mode, so seamless switches stay on the same pixel clock family.

Changes in v4:
- Update the quirk panel IDs to the production panels (CSOT
  MNE007DX1-3, CSOT MNE007QB5-2, TMA TM140ADXY03), and adjust the
  MNE007QB5-2 entry comment: its EDID preferred timing is already the
  highest refresh rate one, the entry only drives the i915 anchor.
- Fix an unused variable warning in intel_panel_fixed_mode_vrr_highest().

cengjianeng (2):
  drm/edid: prefer the highest vrefresh native mode for adaptive sync
    panels
  drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

 drivers/gpu/drm/drm_edid.c                 | 166 +++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_panel.c | 151 ++++++++++++++++++-
 include/drm/drm_edid.h                     |   8 +
 3 files changed, 322 insertions(+), 3 deletions(-)

-- 
2.34.1

