Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E487606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tbV36qZt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71D8310E157;
	Mon, 21 Dec 2026 04:44:29 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D44910E0EA
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:44:22 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-38aa783a172so134699eec.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 20:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797828262; x=1798433062; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UfruJxHWCapJXuMoak88oUDVq3Rr6/sgIFZAPKcRQ4E=;
 b=tbV36qZtbWqS+R6COZZdMxofVGiPL7pgNvISdbsk95A3cShZUvURd3+hKBvKkj2udg
 UsPPTr923Muy6V/UhB42DcCmt+gcNmBlXrFu3mrtqqmJjboQdSm3IFMDRxF8pFl7OqXB
 ocYnYbVbU/pWYi0LrFplU5UocDXCO/aKAH1myNPu2p5WRhVzja5AloePLV/hzbVoDOvz
 /fvFyQfG5TClgvmNPuwTvY4xI0uaVw6cGt25sMxGAj++P1Rfz/ihYUjIvN5faio0U1hk
 E1ezrOMucS+TA7yDgUD914QNj/HQyUGpHSKzT4oteLhh0qxMveXtOiOOjotzbBSFUIRl
 rfbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797828262; x=1798433062;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UfruJxHWCapJXuMoak88oUDVq3Rr6/sgIFZAPKcRQ4E=;
 b=jn1CxSDvJ9uQ9cutwb+Vh3BI5ZdTHwAuId6auE4vR1jzm40INOzHXDKSTEuvGK9zuw
 lCcyZx312f7ppOX9y/VkdDZWnhsg67V/xQCMLY9hAmaElOZEhPhjzfe6XzIm6amaLp5L
 GcAzlhl57ttdOdSQv6zK4rN7g69KhushNuxWAXGfPUaZKOCac3dnaEqgGfmU+gQOJb5J
 rDBZ17sYymz5kc/kZazohZ0pzqrLcTItSKcP6UbOarwdaygbukRkB2QLuzMuV1ZBy70u
 1DbzmhKkIyZZSzPhta8c0k11DnrtcjmPV7mKCMux2q/wCcs1uHMLFobsdBsKlsCayDiw
 E51A==
X-Forwarded-Encrypted: i=1;
 AL+hErG5scwl+18WzcLmdlljgNtfcqWKpT0Zg9giLmpyt7qTNmDg0v4OmjgnedpjWjWL26TRZtg+SjT+DKc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHcvG+AMbzVZiT7rUgIFh2+fGSEiAbzlvAGn2VwUssl9BPpJKT
 gIrclXN8dnSurtoFQTvCq32o8JN8vminKtoB11tzrDpi7/s3hIOOCSyQ
X-Gm-Gg: AZFdTZcdzGubnyHEByki/ywdLyB+kIFjE1R37b8+JxAfU5IrOtOOKpoZ5terfAf+zry
 MbmE19km6dU9qpX8UAUB5htBiEJ+GjokxCmjYKrcJZqfJ1HwSaX8cp7IqZOji9uSM5AgFtMcP15
 h19l19KkawizEAHyzAJdKWXocaeMA1Z5vPL1IiR1KgZs/FF3QbdLSLN8S1v5K8mrFA97TzIeWAi
 UYwgvEZKhUyNgCcer5THShe9GzffNy8BC0LU125FcRRF98fahYb077Ykgo9BITLZDWn0okUWESW
 woHPMNc613ReSuxGFrDm0iPpQ+IEF0CQ8ZivfzZyyH7F0nliRMMCk5GnyRRsgmKUj2v+CZlatX4
 LinHAuJNoeY6CN+TzyH2uvZk0cI4blOu7JBIsTceIEre5QdLmtVF5R5J3vL7DXH6MghQhC16VRh
 xW9o/XD0q3er+r1YLP1a9t/MinuGl+NbjaxLggujHWXjKpWK5ablUw2j5jdaXjzbY0R7CpsxBkO
 kRQ7tE9O87dYRyoW6+DdywZ4lnf+n2EBUJOSHrNP4x99Z70XZZNTrPLTltWCxK4PpXUOn1oX1HP
 CAd4UzUX0uqg/1tRfcqe6vIYyi8z4TxuOFSbOSAFmqtmpoQG4OO6WuAbYhXf1hE5OiQ=
X-Received: by 2002:a05:693c:8802:20b0:38a:b758:a26f with SMTP id
 5a478bee46e88-38ab758a4cfmr3507445eec.2.1797828261591; 
 Sun, 20 Dec 2026 20:44:21 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm20825277eec.20.2026.12.20.20.44.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:44:21 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] drm/lima: fix integer overflow in error task dump
Date: Mon, 21 Dec 2026 12:44:06 +0800
Message-ID: <20261221044404.1858030-3-wirsbf@gmail.com>
In-Reply-To: <20261221044404.1858030-1-wirsbf@gmail.com>
References: <20261221044404.1858030-1-wirsbf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lima_sched_build_error_task_list() sums the size of all task BOs plus
the dump chunk headers in a u32. The BOs are bounded by the 4G GPU VM,
but the chunk headers can still push the sum past U32_MAX, so
kvmalloc() returns an undersized buffer that the following memcpy()
calls overflow.

Compute the sizes in u64 and let the allocation fail for anything
above INT_MAX, the kvmalloc() limit. The bound is still needed because
kvmalloc() takes a size_t, which would silently truncate a u64 on
32-bit ARM, and on 64-bit platforms kvmalloc() warns for sizes above
INT_MAX.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Suggested-by: Qiang Yu <yuq825@gmail.com>
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v3 -> v4:
- Use u64 for task_size and mem_size too and drop the dev->dump.size
  check (Qiang Yu).
- Keep a single INT_MAX bound at the kvmalloc() call: a u64 would be
  truncated to the 32-bit size_t on arm32, and on arm64 kvmalloc()
  warns for sizes above INT_MAX.

 drivers/gpu/drm/lima/lima_sched.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lima_sched.c
index 2457286f1..4dac72f85 100644
--- a/drivers/gpu/drm/lima/lima_sched.c
+++ b/drivers/gpu/drm/lima/lima_sched.c
@@ -282,7 +282,7 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	struct lima_dump_chunk *chunk;
 	struct lima_dump_chunk_pid *pid_chunk;
 	struct lima_dump_chunk_buffer *buffer_chunk;
-	u32 size, task_size, mem_size;
+	u64 size, task_size, mem_size;
 	int i;
 	struct iosys_map map;
 	int ret;
@@ -311,9 +311,9 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 
 	task_size = size + sizeof(struct lima_dump_task);
 	mem_size = task_size + sizeof(*et);
-	et = kvmalloc(mem_size, GFP_KERNEL);
+	et = mem_size <= INT_MAX ? kvmalloc(mem_size, GFP_KERNEL) : NULL;
 	if (!et) {
-		dev_err(dev->dev, "fail to alloc task dump buffer of size %x\n",
+		dev_err(dev->dev, "fail to alloc task dump buffer of size %llx\n",
 			mem_size);
 		goto out;
 	}
-- 
2.56.1
