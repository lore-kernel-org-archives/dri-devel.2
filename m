Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA11606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mysEYwrw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5150A10ECCB;
	Sat,  2 Jan 2027 10:52:21 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A98D10F54F
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 00:19:48 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bf4883872eso5792495e9.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762787; x=1799367587; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vbcBgzDrfBqUDQ8+oGGqdc6PPtMyyVhrBliWxjg+vTc=;
 b=mysEYwrw5UAPXFX0wV1duHMerak3RdzHHN4QQ+vTzt3/PGf3c398eJEt8bqTT46o/A
 L75nGwJSEJJuI3+Ca2yYfIDptXg7Oa91GUqkGcfbU9UnPRaTInHW9QpeH40U6mE3MgHD
 K1iKFgoq+eActXzbmA9yOXs041SOq3k6EW/ODi21jzbB2IWHWxCz56K915Mtvr9ztYty
 r0bTxNX67WJaL8SZ+LNgStKFcBb/5TyolG9nPeGPHJcqgkdxZb7AMXlls9mnMzRbuKhr
 wlsjZQrdwWKRBCCtwKilNqJm4FPWCMXEdj/EvHn3/rSXBexnnVb1MD5v+HCKr25PU5yN
 FkZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762787; x=1799367587;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vbcBgzDrfBqUDQ8+oGGqdc6PPtMyyVhrBliWxjg+vTc=;
 b=KsowCqltz5WvdRQyFS/PUufuqga3Sia7PtO43nZviN0ErX8QGEyhRqo7H2D2nb3RNt
 9MZl3zIUT4TmGoP2DVpU202lVKj55qt51tb2wFjVNGf1rVg99UDCSslb/PI+m3WtSK86
 e4VRJ+lz6PeNzjW8uLadcvOG1BMXd9mbbHoiGkSjiFtIX7ozVgfAjZX3+g9kWU/WFr1u
 DKODdMmJ65Tp9x/sBiZMTHtPvzJicbJomUe6LBM0DLN7YapRaVzZ+wnbqstQ08rMmXHm
 yq3kY9Tw7+aJBzLCTBIn+SK5X9xMnaSg/x7+cZUTDsiGjoFdsiL3Npcoy+tR2vJYBHER
 MIEg==
X-Forwarded-Encrypted: i=1;
 AL+hErGDVSPa1RlY1vGbjUniVLsABtYOQd/Plpl/oQpSPa/mhaEukNCaJOaLXhMW9Yqvh2DdWyt4MQLHJFE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFIPHYkXoL/00UtqSiaSPbkA+pxSbA4Klk5myiiCG7Ukk+dMXDa
 5cp/e2fvcwfbda9md/e9VWwlZ2WZPbubjK5qcufj75oXEENwY6AGiM9cGQzropJR
X-Gm-Gg: AZFdTZc69Euow8M0Ek/N3uSmdM2oBjB31han7QOC7tGKLVC4kSHjEWAdEdQy3oSMmE5
 WSUEEws4XqK2KrARUWESohjPa+94/ywkTrwIF5bogbNsW4SQzH28VxUMpMD5GUdAVXDe9JIgBFS
 JalH4WiApDx83AhHyxSDkLPDhT8NMgVUuB2Lf5HTy1SmS0l7dH9KSX3fVi+6tsT0q5zzkrgLT1e
 BtG0m1xNkLKx8+qfI4/xBWrxJkeqP/hy6lh+cZCVsB6/GnYfhJf6+ow2hqPXNBtSPhKY560JTDA
 yxjqIzDQd3vaPxKtPz78Q++tUMRBgax/cGcvWKQ3EVMQ/Sc0XRg8GFsQbh28+BLg/c16VGOrSmA
 vC47UWx78RyRhthoGuEnLhm4etkLoIt0jp384FfA27spDdb0wCYPkAMKDqkh+hr1ov8Xdj4+Kx3
 XpzqwEJN0NUeVmZWnJkRk2spqofbd2hBIu7ZIIuSYqqco8j22r8Ng9J59ktLSAqXgxFzHXiP1vG
 I9m8wCx/Q9g3N4ieEhNa6crRIX6dsJNspOWPZBv4GbbRzD6xyPpgRYq0bJ3K+EBwI7nyVhixVZL
 N6Gij0TTLPCxHVg+05naJON1NhQi+0zVNVRpPc2bUKOc1b02a38mIUROFA==
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id
 5b1f17b1804b1-4bdcf8d0975mr514545075e9.23.1798762786628; 
 Thu, 31 Dec 2026 16:19:46 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effb00e476sm58929030f8f.41.2026.12.31.16.19.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:19:46 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:38 +0300
Subject: [PATCH 1/2] drm/imagination: Don't grow a free list past its
 maximum size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-pvr-free-list-grow-v1-1-847827ac9784@gmail.com>
References: <20270101-pvr-free-list-grow-v1-0-847827ac9784@gmail.com>
In-Reply-To: <20270101-pvr-free-list-grow-v1-0-847827ac9784@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>
Cc: imagination@lists.freedesktop.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762783; l=2327;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=1PDWA4WoqO0XGDUzUnBKHAa1wYR1UysuAQa4UZeLirg=;
 b=RypIIxNjy6pyJuyobCj1zZEI/CgUbZKlpLanWdD1notjr+cdiIZz03iDcp+WI0lSI3b63S6JK
 Rs58Obyhd3BAwy3W3pupTo1l/crQItm7zGzU7b7XS9OVvotM7Vd7Qc2
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pvr_free_list_grow() places the new pages at

	start_page = max_pages - current_pages - num_pages

and writes their addresses into the free list buffer from there. The
buffer is only checked at creation time to hold max_pages entries.
Nothing checks that current_pages + num_pages stays within max_pages,
so a grow past the maximum makes start_page wrap around and
pvr_free_list_insert_pages_locked() writes page addresses outside the
vmapped free list buffer.

The initial grow from the create ioctl is bounded, but the grow the
firmware requests through pvr_free_list_process_grow_req() always adds
grow_pages, and the create ioctl only checks grow_num_pages against
max_num_pages. With max_num_pages = 1024, initial_num_pages = 512 and
grow_num_pages = 1024, for example, the first grow request already
wraps start_page. Unless the firmware itself refuses to ask for a grow
that doesn't fit, which the kernel shouldn't rely on, userspace can get
the kernel to write outside the buffer this way.

Refuse a grow that doesn't fit. The grow request is then answered with
delta_pages = 0, as on any other grow failure.

Fixes: 6eedddab733b ("drm/imagination: Implement free list and HWRT create and destroy ioctls")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_free_list.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/imagination/pvr_free_list.c b/drivers/gpu/drm/imagination/pvr_free_list.c
index 43b6829fe0..286b91cd14 100644
--- a/drivers/gpu/drm/imagination/pvr_free_list.c
+++ b/drivers/gpu/drm/imagination/pvr_free_list.c
@@ -307,6 +307,17 @@ pvr_free_list_grow(struct pvr_free_list *free_list, u32 num_pages)
 		goto err_unlock;
 	}
 
+	/*
+	 * The new pages are written below the ones already in the list, so
+	 * growing past max_pages would underflow the start page and write
+	 * outside the free list buffer. Don't rely on the firmware to only
+	 * ask for a grow when there is room left.
+	 */
+	if (num_pages > free_list->max_pages - free_list->current_pages) {
+		err = -ENOSPC;
+		goto err_unlock;
+	}
+
 	free_list_node = kzalloc_obj(*free_list_node);
 	if (!free_list_node) {
 		err = -ENOMEM;

-- 
2.98.0

