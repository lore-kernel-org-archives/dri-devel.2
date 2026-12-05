Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EC7606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 09:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DaHW8u1e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DFCC10E262;
	Sat,  5 Dec 2026 09:16:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 427E210E262
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 09:16:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2FE19600F1;
 Sat,  5 Dec 2026 09:16:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796462175;
 b=LRnew6g3fQ51G3ykPEfQZxKXW28ayr9twQJEzTEjSSy2WW1t7AMH7Vr9RzllDbR+Fc0h
 CAPz9OVUaeAYf8/hEVCSB35iKAGSN/UlHvnRjKcWLZhUEFV3ivyitwfyQq8FikV9ZOd1w
 FLpWz17JYZNadevWaxOaj+HzegmOlHPGyLJa+QBgtyr8k4qsHYUy9lplDfPDZSDav4MCh
 GWC8/+9Ql6vGen2wXDfiaHa4XKmQ0fFPFpSYh0CTRiJ3e6pl9gJ2TbrcsqjwZjtmaHR+1
 V9IfW3WTNAr7AfFJZ0r43TN7KWrHubkWSPvcvlW9K5nsEwZ2spIC/gLXK2VpoRc6cxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796462175;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=yjEG8hcjcx1AL31GwwC4TZzcDvHSN2yDEPKQ/Dyhn10=;
 b=R4sIG6Z7wKHvdnKzySNDHibQJSRJhKLDLLkEe6spsz6Jxq2iKh/n9lPElLv/YVbd2eK8
 RnNj61WioeQblu9yK8Uh/FO03x++YjszDWj/2tlZQaz1eJHmzOOn0MJfXtOK3QdKVx+Dp
 fTarwaJcxn7DEoaC1KR9AGIeFarwwk+S/UNTgppizIQ4m7xW6qL7SGPt9KilSXChnqJ57
 5GUbECLuOJrURZby9WlGqlMREWj8Sxr53Ghu03oyvF+BdSba7x9vDL+esNpRZClNCXdcx
 39Lo/2N4Z5tGKyT2VzSTeSd7aNOlkLF80EzWPhRIH8yu26q8nl6kIoDHmyHVegf3/BQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 683861F00A11;
 Sat,  5 Dec 2026 09:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796462175;
 bh=yjEG8hcjcx1AL31GwwC4TZzcDvHSN2yDEPKQ/Dyhn10=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=DaHW8u1eU1hhxEVMWD3/Hcu9BNwStWw8gMGPM/iX49EKK3ntj7rqmP1rMy7slQCph
 WlNMFC6/QnDM5wrchHc6xnFNlFkdc3EXC9W7tNhFB/IZ/NW7uZoylhX36zIsnA/dOc
 pWCrr214+HMoA4Rv9EyAE0NwAga5VflKzt7CR0ZmmUfSAmuegnCgkcMx3M0cCPvfcO
 GHgc48v/sJDNafh8YGceaTaZGZR+M12hoO2Af4qSe9HaH0Q6WaxI++yTtUGUhWK4uJ
 o2SHl/oxYLEbBBf3GmL+XPr0jzBBd0N/C0httTDhVx+OxQ2tWnFT+HfhRXfwOQwLfu
 cd5g4r0y/0Eww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id EDBC05022D;
 Sat,  5 Dec 2026 09:16:14 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 17:16:08 +0800
Subject: [PATCH 1/2] drm/format-helper: Fix gray2 packing for partial bytes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-patch-drm-format-helper-gray2-v1-1-af4f170ed511@gmail.com>
References: <20261205-patch-drm-format-helper-gray2-v1-0-af4f170ed511@gmail.com>
In-Reply-To: <20261205-patch-drm-format-helper-gray2-v1-0-af4f170ed511@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, 
 Marcus Folkesson <marcus.folkesson@gmail.com>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796462173; l=1413;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=tlLw2c1jFMWnqzjrOLhZHlYiVmAGqFGe8kdEbXXO0/Q=;
 b=Tb8Cx4CqTi3fbU0dp+hZsXYXxh3NeHctENveMfGHSOBfUoPCsuqyX5BTUrvoJX+1RvbbfNlxW
 v+kvsRVHRGkAhFJyrgyfyIGdxhsXTOmlTMCJjkgV9NOfF6p6dJS6IIR
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: pavee.zheng@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pavee Zheng <pavee.zheng@gmail.com>

drm_fb_gray8_to_gray2_line() shifts the output byte right by two bits
before inserting each new pixel in bits 7:6. A partial final byte gets
fewer than four shifts, leaving its pixels in the high bits.

For example, in a 125x8 XRGB8888 damage clip starting at (0, 0) on
a 128-column ST7571 panel, a white pixel at column 124 goes into
bits 7:6 (0xc0). The driver reads bits 1:0 and gets gray level zero.

Place each pixel directly at its two-bit offset from the least
significant bits. This preserves the layout of full bytes and leaves
the unused high bits of partial bytes clear.

Fixes: 8bde81ec6842 ("drm/format-helper: introduce drm_fb_xrgb8888_to_gray2()")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 drivers/gpu/drm/drm_format_helper.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_format_helper.c b/drivers/gpu/drm/drm_format_helper.c
index 6cddf05c493b..a83bbfcf5cc6 100644
--- a/drivers/gpu/drm/drm_format_helper.c
+++ b/drivers/gpu/drm/drm_format_helper.c
@@ -1176,9 +1176,8 @@ static void drm_fb_gray8_to_gray2_line(void *dbuf, const void *sbuf, unsigned in
 		u8 byte = 0;
 
 		for (i = 0; i < bits; i++, pixels--) {
-			byte >>= 2;
 			px = (*sbuf8++ * 3 + 127) / 255;
-			byte |= (px &= 0x03) << 6;
+			byte |= (px & 0x03) << (i * 2);
 		}
 		*dbuf8++ = byte;
 	}

-- 
Git-157)


