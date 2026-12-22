Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4C2606A338
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fm/DSivP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C65C10FC01;
	Tue, 22 Dec 2026 20:20:31 +0000 (UTC)
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com
 [209.85.128.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D573410F067
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:24 +0000 (UTC)
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-8b9149a795dso11686197b3.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970824; x=1798575624; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mHpvCaVSu3fIp4Mgm3kxeCzjOo1/uGYyLK4x14A6qcg=;
 b=Fm/DSivPHieYz15hzkr0ti8vdTRSYMTXpJB81y0vOgRXlDC/w9GL1B7mbqniwu2hD2
 nwR5DLi4ePsjPfNxspgYWkS6DA+UbxoiGvy/Wc9Zh3NOklBfopctmCKEWJGySTyIyfRb
 BtaAn1sn6xQcrPubrMcxXUB6+F8fMzi6MGbZC/DEGMHCN3j/BlpgsmktCfL6VAa8TZcF
 t7Mwz715hBaZZObbyUoI3qIaYm8xHF8OrNK3hub+IASos6BLfGIiIVwl98t2LrvYxL/y
 DJMB3dJmNaD0UD8c5RSiRodLp1aFeIW5LoJQHNMvHJBnCaCh4MUP2qyq0hvUcf2gewm1
 ilDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970824; x=1798575624;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mHpvCaVSu3fIp4Mgm3kxeCzjOo1/uGYyLK4x14A6qcg=;
 b=INouU5Hxv+io+jjcVKjLkWOY1rmeEXQTSbVwojG4NVnBJ7tNe9QL9TtDWlZFIPqFPK
 EG4ZyBzxj1/M7Xc+eRmrt0jWdu2YSioxKtjRZSd09RnkuV9VY/pybTrk/uHkX/cvtM9t
 DVrhbBxE0koSKLuh6HmWXzjwnQ3vHutiw/RTYdYptIuhet9nkxj2AXC0qfabxj2/6p3U
 nESqAKw+pCZDLv73uZcYWOPfLQapvC/Eo+AkZDsC86J2tZrKg18VBkYgV78MMb8cZg3s
 WM0NdIH+6LZaOpqgi/5DsBoeP76cwGQty32/5p8icR5lArxpcDJdw3+ClQsBDnuYweDx
 cuOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHEk79th9Fp6CRIcHmV/3rJINnzWrU34SkW+1wH8xib+qmrajqEzTRULDuiuJJtMm0DvMBqNPMGkZs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE+cMY4sgqBdp3WEzsq4NfqEcaIgi+FKYeF4HSOz2xAUMW3bEug
 j4JkROw/7cUTyMh/KbOeO50jNYLOTsN94sTUvS8OBVEkFt82dg8NwIVI
X-Gm-Gg: AZFdTZeS58a01VgpaxvkzToNcRtj4X63xScjoLGGaMHGcz16upRTyvS2ZBTUFXkzV16
 3yTsrhLrlL0sZXST5uTGyMgedq+v/kM7+ZV0xrh4Kfhcx6bLsW+GTKRymQsd9TuG4nu8UNFyObp
 JPz7SOHtmsuLf/NzwyxfGYsUUjg4aHrB6BHg64S02pVw5UGUeraKLiAzAiyZX3wkfMahXbr/ayr
 WqZ53WcWeE1XhQgEpbgDya8/VhVLMuvbPDYTlcXOqxBPdgTFDHtGIs5VLjvMmmXluyc6c5WQxCd
 iEsCuogvWVXX6pehTBIf1xqiq55F7x5aq8YMisWrqYjbhftHZX/OP9042T9im3y26TzXCHs38J1
 9TewSMWSveVEFprTvG3G5HwHXCZ9wZman6JUJsTr6azvMgVdE6uI6hpuwHOhw58gqowkxM+KfKk
 y358SopxWfrf7lvyn8BHIasIfMsmuQ8BaSq61L8zTvPKrf+XGxmqik9mCpwVPVkNMxuDehnXOLW
 6GH07imFRENOGM0pZgvv8FRJY7bUl/NHtJQw7LXq12AouUq6fW+C90lN63pgwM9UYXOnMDGv5RM
 7jm/hEbDp53N1XjhjmNGxGsVDgGqt3UiFtje6ViBB6Tert1jCNPXzRHBc3MsnKsMQMfwbFsLA46
 8k2TnxhX4lNKmXPHrBT4XpRbud1Dj5ScsInug5TVX6kLZ8RvwZaNgEJS7OK80UIY=
X-Received: by 2002:a05:690c:5c15:b0:8a8:7e5a:dc2f with SMTP id
 00721157ae682-8b9192d4035mr9082247b3.12.1797970823910; 
 Tue, 22 Dec 2026 12:20:23 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b92603ade3sm3619807b3.14.2026.12.22.12.20.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:21 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:20 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:16 -0500
Subject: [PATCH 5/5] drm/radeon: free saved ring contents with kvfree()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-fixes-v1-5-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=dspmvxJl/UwvccYpdJH9pn4KfyAaNBh70NgOqZkSibM=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btdY+X/sXmiWyDn73aelt1/UC+mL/ul7vLPU6N7Td
 28fqTev7ZjIwiDGxWAppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATHXIDkaG2dEr9ofuuvfuZXbtld9qkduz39xQvVb29K1DaMceu6hoO0aGZcwXWDO
 6441OaXzaY93w9/GJufKLnkV9MJjb9eJbV2kDHwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

radeon_ring_backup() allocates the copy of a ring's commands with
kvmalloc(), and radeon_ring_restore() frees it with kvfree(). When the
reset itself fails, radeon_gpu_reset() skips the restore and frees the
copy with kfree(), which is wrong if it came from vmalloc(). The GFX
ring is 1 MB, so the copy can be large enough for that.

Found by reading the code; I have not seen the reset fail.

Fixes: e5a5fd4df21b ("drm/radeon: Use drm_malloc_ab instead of kmalloc_array")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/radeon/radeon_device.c b/drivers/gpu/drm/radeon/radeon_device.c
index 9e4dc4531c90..3bd9fe3ea2f0 100644
--- a/drivers/gpu/drm/radeon/radeon_device.c
+++ b/drivers/gpu/drm/radeon/radeon_device.c
@@ -1806,7 +1806,7 @@ int radeon_gpu_reset(struct radeon_device *rdev)
 					    ring_sizes[i], ring_data[i]);
 		} else {
 			radeon_fence_driver_force_completion(rdev, i);
-			kfree(ring_data[i]);
+			kvfree(ring_data[i]);
 		}
 	}
 

-- 
2.56.1

