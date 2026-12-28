Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67140606A6AE
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Sd8J3YIk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C29A510F37A;
	Mon, 28 Dec 2026 22:49:05 +0000 (UTC)
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com
 [209.85.216.100])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA67310F37A
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:48:54 +0000 (UTC)
Received: by mail-pj1-f100.google.com with SMTP id
 98e67ed59e1d1-3bb81a06d39so2658552a91.2
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:48:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798498134; x=1799102934;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SH1DdH1425CEGbWz9PYukj2mgNJmPu93sRZNMjJEOIc=;
 b=BeKnn+EeWHDCZbsoCfhI6cM0HRGFzdrA+Ygc/HI74AHNGaBHmjpIEv9k+eFSWo6dyP
 F8IolI4zBNNz0/xXa8fm+GmHeO+KitOqQEtBKR/36/9WXBn5P1uQYzeIwzAwKFXU/JsP
 8PSH2X3mGUwnqriaAqARtiPAV1lYnpiuOWE2RweExKq73mNLZcbcfh7Dd/A7hBtfuIU7
 g5ZmEUSW0b6ZnC8TFJ0ybr1q4ng2QnVzw6HwBa0nIBUxGnGWWah6zFvq0Cz9MhLSeZx+
 ALxA+lWRGuohIla0JcOE5qhUfiAM38uOlSms8hlOsN8yoK/GHE11R8G35u6pK7i27Hwt
 /jSg==
X-Gm-Message-State: AB4q+uEdZrfABbVwzLQPfML2zcptIWBHPzrvDzUvIRZlEidGAFv7MPnr
 X9g8rGpxhnnQuV1Inhr6PI8EHtXBT8gpcX+KNv0B4fuUOB3M6Dv33jOpA+8HPU/EnrC45V+vKtB
 IeUlAkTnTDoQX2J55P5n0lcJFFSN6JPCm9iv3fSSaTeOhMg0PRCncsGPJ4Cfacpkq8mt8kht+6A
 W1XMHWJ/ugLLMs/gbjfBjckFk92B7jgqJD4ZbNf7rN0Ipo+CPXB0HDOUG0Bq8W2hqeLecCC6c1e
 8gqrTsTnUnMtSVcDcAF
X-Gm-Gg: AZFdTZfz6rpL4JHW54o/bNkIPflQF+Xg1gPQFR4YAdN+lnCAoZCHJEpSE2IgfR9FuDm
 K4qpTkFSaUVnM1d3Ia8TxdtjJob+ts4BzoqAnwCATjchfpFYwHj44v3LqVHuJdOT2pHEAsPER23
 EtuaUawhSe/BH6DQYGOcVodDIJvWeHPhRyHsAEa28ZTn7nmlCOf1tqsmzRNJOnYK5Zix8jZ9tH3
 5CEwJVvuC0amCj7pS3NI6obHqs1o/a6C/+YD2C9NHODQoihL36ydMjEJq6AhU1wHrcgvT8Yd4w6
 +bDX11W8EJ8Q2MyCEkTEme8eDXPcCbZueKGbKGe1Tl0I3auhjm+X2H0ub95WM4MVRas6+64XYbg
 xvzL1t0WknKOAeoSxYvpyeOwq+GNnxcgoR9dd2WxavpUJUHGtV5vpxKEjEDcTLyOhSCRCimHnOl
 Nw50bAydXmZOl688cFDEzoaBbpGWWDdRY9sRX/YIQUdICbuA==
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id
 98e67ed59e1d1-3bbbbbd0e86mr17028028a91.67.1798498134378; 
 Mon, 28 Dec 2026 14:48:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3bc2b8f716fsm10027206a91.8.2026.12.28.14.48.52
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 28 Dec 2026 14:48:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9210ad74fdeso86681436d6.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1798498131; x=1799102931;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SH1DdH1425CEGbWz9PYukj2mgNJmPu93sRZNMjJEOIc=;
 b=Sd8J3YIkos4ii7coXP5/A4MIVONMH3ixKJS41lAr1/YMg6reLB278+eA3tDMJCaxy9
 59g86vPcVpkcAYsd2mnPD7FSNqIEzeATLaQ7XnZrDRLqE7KO9UoqNkaBF5wPlQPwX1GZ
 16wpZw/wFAKfM+u/ki88J1qslcM+0FZ8Xh8Rc=
X-Received: by 2002:ad4:5ae2:0:b0:926:4d4f:d754 with SMTP id
 6a1803df08f44-9264d4fd930mr350954246d6.58.1798498131603; 
 Mon, 28 Dec 2026 14:48:51 -0800 (PST)
X-Received: by 2002:ad4:5ae2:0:b0:926:4d4f:d754 with SMTP id
 6a1803df08f44-9264d4fd930mr350953986d6.58.1798498131056; 
 Mon, 28 Dec 2026 14:48:51 -0800 (PST)
Received: from vertex.localdomain
 (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92660890250sm106961516d6.7.2026.12.28.14.48.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:48:49 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com, linux-kernel@vger.kernel.org,
 Zack Rusin <zack.rusin@broadcom.com>, stable@vger.kernel.org
Subject: [PATCH 1/2] drm/vmwgfx: Fix a NULL dereference when disabling legacy
 display units
Date: Mon, 28 Dec 2026 17:48:45 -0500
Message-ID: <20261228224846.1197321-2-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224846.1197321-1-zack.rusin@broadcom.com>
References: <20261228224846.1197321-1-zack.rusin@broadcom.com>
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The atomic helpers install all the new plane states before they update
the planes, so when a commit disables several legacy display units, the
ones updated after the first are still on the active list but no longer
have a framebuffer, which vmw_ldu_commit_list() dereferences:

  Oops: general protection fault, kernel NULL pointer dereference 0x48
  Workqueue: events drm_mode_rmfb_work_fn
  RIP: 0010:vmw_ldu_commit_list.isra.0+0xf9/0x3d0 [vmwgfx]
  Call Trace:
   drm_atomic_helper_commit_planes+0x28e/0x310
   ...
   atomic_remove_fb+0x321/0x380
   drm_framebuffer_remove+0x6c/0x240
   drm_mode_rmfb_work_fn+0x77/0x90

That happens when a client whose framebuffer is shown on several units
exits, on unload and suspend, and when user space turns off several
outputs at once.

Skip the units without a framebuffer. Their own plane update takes them
off the list later in the same commit.

Fixes: e9cebe837be7 ("drm/vmwgfx: Fix LDU X blank screen until mode change issue")
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c b/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c
index a7828b8ed68e..814f1ddf1ad6 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c
@@ -92,25 +92,35 @@ static int vmw_ldu_commit_list(struct vmw_private *dev_priv)
 		int w = 0, h = 0;
 		list_for_each_entry(entry, &lds->active, active) {
 			crtc = &entry->base.crtc;
+			/*
+			 * A commit that disables several units takes them off
+			 * the list one at a time, after all of them already
+			 * have their new plane state, which has no framebuffer.
+			 */
+			if (!crtc->primary->state->fb)
+				continue;
+			fb = crtc->primary->state->fb;
 			w = max(w, crtc->x + crtc->mode.hdisplay);
 			h = max(h, crtc->y + crtc->mode.vdisplay);
 		}
 
-		if (crtc == NULL)
+		if (!fb)
 			return 0;
-		fb = crtc->primary->state->fb;
 
 		return vmw_kms_write_svga(dev_priv, w, h, fb->pitches[0],
 					  fb->format->cpp[0] * 8,
 					  fb->format->depth);
 	}
 
-	if (!list_empty(&lds->active)) {
-		entry = list_entry(lds->active.next, typeof(*entry), active);
+	/* Skip the units that are being disabled, as above. */
+	list_for_each_entry(entry, &lds->active, active) {
 		fb = entry->base.crtc.primary->state->fb;
-
-		vmw_kms_write_svga(dev_priv, fb->width, fb->height, fb->pitches[0],
-				   fb->format->cpp[0] * 8, fb->format->depth);
+		if (fb) {
+			vmw_kms_write_svga(dev_priv, fb->width, fb->height,
+					   fb->pitches[0], fb->format->cpp[0] * 8,
+					   fb->format->depth);
+			break;
+		}
 	}
 
 	/* Make sure we always show something. */
-- 
2.53.0

