Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6B1606A6AF
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SyU7Wxp1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD0ED10E7C1;
	Mon, 28 Dec 2026 22:48:58 +0000 (UTC)
Received: from mail-qt1-f226.google.com (mail-qt1-f226.google.com
 [209.85.160.226])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFE4F10E7C1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:48:51 +0000 (UTC)
Received: by mail-qt1-f226.google.com with SMTP id
 d75a77b69052e-5603e0fe3bcso65098951cf.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:48:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798498131; x=1799102931;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=A2R2dlGs8WLkm04v/OLi68NnFxQO9Pb2LhMi6dcP/d0=;
 b=eic5nbl2qtS1UTsCyNROGoUMlylyIdrr2EGePFkgeX6vgIJTBgNPeiJ3BeK55yvrX5
 /1796VOg5bOiTYXPq/pxH8GdlPW5dWU/ZKuNL4uid5pw9y3RmAcFWVM3zeINpBc8Iml7
 wr8U7qkguU/qxLers2f/4zvUNK2DeK5kj6m7q40tugaxLklvTH0ar8La3DLd0TtJVzGt
 LJH/J77f+zE+blQ5kMNgMc5UCJosKbxFvNKujtTitewrScRPnOl67BoTwc7JQFUxFMX6
 dExcBItE9/AJsntVQpzrWlT85l5r+vK0tR6KxlbTiGRy/rKBis9geK0+iRFRmiHmrcac
 sp4w==
X-Gm-Message-State: AB4q+uFuBpnFpTS0h6VGKtBfJK36t6BhvPAH2mjWUAW6KpJOFuvJvNud
 aSPK1AYgTz71Dksc1YFE15et5oKqB1wA0UdBrvDUkdXseGYTeqWgDryJcF5a2MnfQczrgzdDAgS
 oafGdszRgfAea7aND5yL9kV/DCX0aARO5ks+4y7gSlzqULFyakqH7/zv+X+6XmL2H5uczKwX0Qi
 3xrPdbMz3IN3AklFXKKMRIpxIlz2pboIlkpHgIkXckx7CRWJm7UDGi1BZO7UsVfbRizzIM+/oLX
 4BtTyAxt85IzBaW9WAe
X-Gm-Gg: AZFdTZeaWGgcp4O0PyU8/D+Hi8p0EBsUJgk5wlsZn7kz12ekbyfx3S7c1zHEJp4PyOn
 HVzfH+7e0m1mb8CQMThBvfOSLZgaj3g7JVuuhzau3MIRiQgD9eM8lrDDPhQ8GZVX85FdIWD4I/O
 /14sc4ZLHUEEXCkLleTy+1XAPMDBkbDyfE2RyUe6m71yUDC46KlawAymLIrB70RAu5ckCbyZdoL
 qY2Uw18BKIY7FvHtV1WVgk4rK+BDuEef7YTIsTntF4vzvJKounCvcWfnHMKSrWfgxP3eWpKz7OL
 7aaH/ZMjoSgGkpMjaSRLA34lHb6gFaC0B52ZMZYYzKM+gbZ1fYEDzgOLPEqIvfJePxRTFVO8PML
 VqUqGuwQ6S4O074YE3ij5uIHiXRPEu4R2CJRiXXYdaYVcsLez/z1yA6F0g44XTArgkbrZpNL+i3
 yd0DKDqmM6oPy0yU0P0Yv6C3nM1MP5P/8GOTqMYMqV
X-Received: by 2002:a05:622a:648:b0:560:2105:5006 with SMTP id
 d75a77b69052e-5622a081c09mr170915671cf.26.1798498130601; 
 Mon, 28 Dec 2026 14:48:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 d75a77b69052e-560796d09a2sm3957241cf.43.2026.12.28.14.48.50
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 28 Dec 2026 14:48:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-95266775625so1143460385a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1798498129; x=1799102929;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=A2R2dlGs8WLkm04v/OLi68NnFxQO9Pb2LhMi6dcP/d0=;
 b=SyU7Wxp1EYufVJrhsge2rxL52G/whld6i3dkHZ/mk97auK6KgZndyLSyY8ipR/rgpw
 RWiuWU8JWEMAxfaWq4k7p8Cl2byacSLgvgKEtpAaX/FBLuTPGiXJy0XpGMuSQuOCTQ0g
 Gc+srazjJ+3pEyQ+b3SYfz5Mr9wgrAMVxv7Ak=
X-Received: by 2002:a05:620a:4512:b0:949:a13a:34eb with SMTP id
 af79cd13be357-9562b3666bbmr3967831785a.29.1798498129686; 
 Mon, 28 Dec 2026 14:48:49 -0800 (PST)
X-Received: by 2002:a05:620a:4512:b0:949:a13a:34eb with SMTP id
 af79cd13be357-9562b3666bbmr3967827585a.29.1798498129046; 
 Mon, 28 Dec 2026 14:48:49 -0800 (PST)
Received: from vertex.localdomain
 (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92660890250sm106961516d6.7.2026.12.28.14.48.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:48:48 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com, linux-kernel@vger.kernel.org,
 Zack Rusin <zack.rusin@broadcom.com>
Subject: [PATCH 0/2] drm/vmwgfx: Fix disabling several legacy display units at
 once
Date: Mon, 28 Dec 2026 17:48:44 -0500
Message-ID: <20261228224846.1197321-1-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Disabling several legacy display units in one commit dereferences a
NULL framebuffer, e.g. when a client whose framebuffer is shown on
several units exits (patch 1). vmw_kms_check_implicit() also checks the
wrong plane states, so units can end up with different framebuffers,
after which most commits fail and lds->fb can be used after it's freed
(patch 2).

Zack Rusin (2):
  drm/vmwgfx: Fix a NULL dereference when disabling legacy display units
  drm/vmwgfx: Check the new plane states for the implicit framebuffer

 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c | 16 ++++++++++------
 drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c | 24 +++++++++++++++++-------
 2 files changed, 27 insertions(+), 13 deletions(-)

-- 
2.53.0

