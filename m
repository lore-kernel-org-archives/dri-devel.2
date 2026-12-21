Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA84606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4ZB730c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EDF410F335;
	Tue, 22 Dec 2026 08:34:48 +0000 (UTC)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com
 [209.85.208.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D630D10E3E9
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:20 +0000 (UTC)
Received: by mail-ed1-f48.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fd5so211156a12.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:52:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897139; cv=none;
 d=google.com; s=arc-20260327;
 b=rH6NroYMwwggnPazgPo98WUgzA+pbKD9AS/yu478BXoeZgO3BrHEkZ5UUezrzVf1Xn
 9h6BmNYROxKyskQPqLa/luD2OLTmI9JMOFu8b+s3dASJ9y5iyM1ZGFI0N/T1kF0apVN/
 vwWv2+pnv1bAMe6JORO/Kla4ADNYr8yf942JYS/0xyIRtOsrSNJCCR96XGeuNgVaHRpq
 z76MAimILcMdoUJFhg9I40pudEj+CtXqmg6OTmtnknGTVkMmFKPJjU+Ig0oLVb2cJ3vC
 K+fMHj/ROJefyfIQ38qSgnVRTH87oDKmT3Br8D+5ItJyACbkg+Z2rjoD50bzKPH2481z
 CvRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=KbY08Lpl1MW4p+wSSDODk7JoPbYr1xi361tPzE/WEts=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=lhOGBEAlVXihA8sOdFytbmzEil2vRVoJ+MoYKjIHJ2qT66tP9IzswbNGr/Jn7tYoSj
 TvA4NV8ORT9WQU3xY2pQThewDJLM2r44ykzgHI0DtiBEMMs0RGsQGLdV95OYcVIREy7h
 PeDBcxnBWBwSd+Zpf9nXSm8zUAraetW7t8BRbcfwZAK60JSgotwnSsBfin3Nup9la3Bo
 gDZvihCDDKjzUgZRFN3RHoBz5iSFpt0Ba2ojtQAl0xKS74lGBtbJT528K3d6PExCV9H6
 nmmtiX6ZM+Rhn7VStBAQW9qdcEmD6l8shAmlNPr/e4brw0SlnJxYlu4Ip0K5IzHm6GI0
 ZGbw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897139; x=1798501939; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KbY08Lpl1MW4p+wSSDODk7JoPbYr1xi361tPzE/WEts=;
 b=a4ZB730cr6JMVVJwFQaSjCCNoDLfEfBKiPda9LGuVP2ciMkE8IdWnjPU9Yr5jtvOb7
 uR2xgyyDJE8Roar+d3eHQfzG0qewx/Z0ly9to1dn69AsoF+dxOABK8IJ16aOyBYNJ151
 YcLA5mcrLqymUIoHDNjjN+pMAUx8od5Amc2PW7f7tCVnheiXDV92hMj3wIcV2HsrBTmQ
 w2ZwRhmDemk3L0+TO+V0Ojaykm7Ok/B4G0W/wl/tGIbieZHH1xOC2CWxb3UTwdG3W9Qf
 SropFapTyjvZZLhcXBveVq9r9A5etAe3Y8+TRHvSi44SMyLMkaJmlMrq6fHbyd4YjInn
 rVcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897139; x=1798501939;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=KbY08Lpl1MW4p+wSSDODk7JoPbYr1xi361tPzE/WEts=;
 b=WZ5sMNU/1vyJciwm+GMuKDKOuIiHBSMSMbMzRbV6RRJ/DcJOuoFU4x7ozskGbS+cbC
 3CDw+UxjlX4Xp2lXjSZc70bNHQ20AEDWRueRnC6vFSpSSZkccicQPfNBzm8vqwWfvYPx
 45WcjWGcxg1PI3BOn6rc6HQId1gpJXpkopUlxYCAdLDEqPgBk1Swh5a3PmT7IaQOe9jE
 KB4gTUumcA1pgqrxVkrEYRkajXuaCFYs2LbAJHqOrTt7e0ckazfbbwvYI7+MVr5c2zZq
 hNFWVJ1T041bKhuHftdxbsvLdbjW2pkqB2WPY5irUQ81Dxbu/D2Lu2CJWlfnj83E7ewI
 IC7A==
X-Gm-Message-State: AB4q+uG17brf1Du5fKPNje17vna2CMnDB2ZdF0Y4CkW018MFRrMOj8mX
 QXmBWEv8VMcI9YgdkW7uRF5sf8fvmbtmdmxsJZH3c3/KKeTRw2dk+nZKvy1OGEWJcvSRtFxiFZ5
 uLU73DcHtBmmsu9KgpqAMchdQOz9VQp8=
X-Gm-Gg: AZFdTZdl1643h4dIDXyIJyVna7Motzz92w7nE/Ui0d4kGyjK2UTh18vwqDTXFIxfww4
 eYv7g4Y8xWR8U1SlHfAHB+KJbwy88KkBH64x7wpDWtikuG8BDPosDCynSKn3WaSL1VBj/PKQbAl
 p3Af9XXlBk7Q5yeY+m6xPR/oGknbTWBWAZBQuOLVkicEEEWD0IPOIopzkbR/5WBcEfGr7UExpp1
 1znKpfwhVzcxFX3JmN9HYv9OLf4RrfyBuSQgf4/9jZKvY3CuBZz02vMICnVpy01OZvLtUVEc5Ph
 wh0cz+6OV8koGsr6SVmn8d+ptwyFA1y2y0npisG4B9kzxuSiuUanrYltA3hEpcSvKZA46ZgS8Ng
 7F/DYBt2JakPl+TMyaOkPORpJhi/O69B9QT7Iagpv2pSWmV66XvYjTO3Ohwg=
X-Received: by 2002:a05:6402:2106:b0:6cf:9d28:dd46 with SMTP id
 4fb4d7f45d1cf-6d2ffda378fmr121027a12.31.1797897139133; Mon, 21 Dec 2026
 15:52:19 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 21 Dec 2026 15:52:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:18 -0800
X-Gm-Features: Aa3M54rribWnS7kjgas5bYsPEdbNqk8X8qZwPW1i6Goq9BYdsXI5UkRWe4-mNmE
Message-ID: <CAG_2M58v-tyP=cmp+5TWVmm__x7v2S8f0F8gQ5BmLbV6=p77ew@mail.gmail.com>
Subject: [RFC PATCH 06/13] drm/nouveau/instmem: verify resumed instance memory
 contents
To: nouveau@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Compare restored instance objects with saved bytes and record the
results in the diagnostic snapshot.

Signed-off-by: John Syne <john3909@gmail.com>
---
 .../drm/nouveau/nvkm/subdev/instmem/base.c    |  7 +++-
 .../drm/nouveau/nvkm/subdev/instmem/nv04.c    | 33 ++++++++++++++++---
 .../drm/nouveau/nvkm/subdev/instmem/priv.h    |  1 +
 3 files changed, 36 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/base.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/base.c
index 6b9ed61..9e5a63e 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/base.c
@@ -29,7 +29,7 @@
  * instmem object base implementation
  *****************************************************************************/
 void
-nvkm_instobj_load(struct nvkm_instobj *iobj)
+nvkm_instobj_restore(struct nvkm_instobj *iobj)
 {
 	struct nvkm_memory *memory = &iobj->memory;
 	const u64 size = nvkm_memory_size(memory);
@@ -43,7 +43,12 @@ nvkm_instobj_load(struct nvkm_instobj *iobj)
 		memcpy_toio(map, iobj->suspend, size);
 	}
 	nvkm_done(memory);
+}

+void
+nvkm_instobj_load(struct nvkm_instobj *iobj)
+{
+	nvkm_instobj_restore(iobj);
 	kvfree(iobj->suspend);
 	iobj->suspend = NULL;
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
index 420d813..ff42b5f 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
@@ -169,11 +169,31 @@ snapshot_saved(struct nvkm_instmem *imem, struct
nvkm_instobj *iobj)
 		       nvkm_memory_addr(mem), size, crc32_le(0, iobj->suspend, size));
 }

+static void
+snapshot_compare_bytes(struct nvkm_instmem *imem, struct nvkm_instobj *iobj,
+		       const u8 *actual, u64 offset, size_t len, u64 *differences)
+{
+	const u8 *saved = (const u8 *)iobj->suspend + offset;
+	size_t i;
+
+	if (!memcmp(saved, actual, len))
+		return;
+	for (i = 0; i < len; i++) {
+		if (saved[i] == actual[i])
+			continue;
+		if (*differences < 16)
+			seq_buf_printf(imem->snapshot,
+				       "inst-byte %016llx %llx saved=%02x restored=%02x\n",
+				       nvkm_memory_addr(&iobj->memory), offset + i, saved[i], actual[i]);
+		(*differences)++;
+	}
+}
+
 static void
 snapshot_load(struct nvkm_instmem *imem, struct nvkm_instobj *iobj)
 {
 	struct nvkm_memory *mem = &iobj->memory;
-	u64 size = nvkm_memory_size(mem), offset;
+	u64 size = nvkm_memory_size(mem), offset, differences = 0;
 	u32 expected, actual = 0;
 	u8 bytes[256];
 	void __iomem *map;
@@ -183,7 +203,7 @@ snapshot_load(struct nvkm_instmem *imem, struct
nvkm_instobj *iobj)
 		return;
 	}
 	expected = crc32_le(0, iobj->suspend, size);
-	nvkm_instobj_load(iobj);
+	nvkm_instobj_restore(iobj);

 	/* Read back the restored object after nvkm_done() flushed the writes. */
 	map = nvkm_kmap(mem);
@@ -193,17 +213,22 @@ snapshot_load(struct nvkm_instmem *imem, struct
nvkm_instobj *iobj)

 			memcpy_fromio(bytes, map + offset, len);
 			actual = crc32_le(actual, bytes, len);
+			snapshot_compare_bytes(imem, iobj, bytes, offset, len, &differences);
 		}
 	} else {
 		for (offset = 0; offset < size; offset += sizeof(u32)) {
 			u32 word = nvkm_ro32(mem, offset);

 			actual = crc32_le(actual, &word, sizeof(word));
+			snapshot_compare_bytes(imem, iobj, (const u8 *)&word, offset,
sizeof(word), &differences);
 		}
 	}
 	nvkm_done(mem);
-	seq_buf_printf(imem->snapshot, "inst %016llx size=%llu crc=%08x
expected=%08x match=%u\n",
-		       nvkm_memory_addr(mem), size, actual, expected, actual == expected);
+	seq_buf_printf(imem->snapshot,
+		       "inst %016llx size=%llu crc=%08x expected=%08x match=%u
differences=%llu\n",
+		       nvkm_memory_addr(mem), size, actual, expected, differences
== 0, differences);
+	kvfree(iobj->suspend);
+	iobj->suspend = NULL;
 }

 void
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/priv.h
b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/priv.h
index b423f01..175e56b 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/priv.h
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/priv.h
@@ -51,5 +51,6 @@ void nvkm_instobj_ctor(const struct nvkm_memory_func *func,
 		       struct nvkm_instmem *, struct nvkm_instobj *);
 void nvkm_instobj_dtor(struct nvkm_instmem *, struct nvkm_instobj *);
 int nvkm_instobj_save(struct nvkm_instobj *);
+void nvkm_instobj_restore(struct nvkm_instobj *);
 void nvkm_instobj_load(struct nvkm_instobj *);
 #endif
-- 
2.55.0
