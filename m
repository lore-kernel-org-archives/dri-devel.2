Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59541606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwEV06o5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 614C910FC02;
	Tue, 15 Dec 2026 08:04:51 +0000 (UTC)
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com
 [209.85.161.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 081D610E343
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:47:01 +0000 (UTC)
Received: by mail-oo1-f46.google.com with SMTP id
 006d021491bc7-71c60b5443fso180441eaf.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 18:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797302820; x=1797907620; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iHlUjzNcxXl+JQnLNnglysJeKFLjcFmS92sdHKMtNhU=;
 b=uwEV06o5gDbL2DW008eYgaKStb9WVfqizIhQdOWqTSfdLiSPvezxqEU9CVktE7pW5w
 gKXF8drakS9qbsOcJPRTWvsmsAjVOYwgjkegHhvS+Pjs7qWr9Aq3JWgCANVt0Vc+urY6
 tSpfTHow3OB0QH9wvBpccnkjhE/ehx3YeMcfprZxQFE+LoKFNSqRKUSyBHnMswlZSNtN
 ipLByhNDcEtUhJyi/+gG62zKjdrJOfIyUtniXtSzoowS3lFsAjIaqEKSYsTvvDt9y+N+
 uCqayWSfyUIcungmbB46xc2iNHPm0fts0+gRFMdnrUBMgiupbe6h4+/o5P2Ba1TK2ex7
 Bgbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797302820; x=1797907620;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iHlUjzNcxXl+JQnLNnglysJeKFLjcFmS92sdHKMtNhU=;
 b=hywZRM+ZHNQN/rpEURG4wWODQYIR/bClS/Mf+/0id5m015uDHXJy4b5OeJOrddlFGq
 d3zYrcCGHe7G9dDe0Bjy4q5Cg2qaAVXhZPw2+2/ScQQIcMOkFVnLkRvRPhDMVAarSIJ0
 rHZkU4WLvDr1g0IzG8CymuPO9Mbl4RZ5EUzx0/0hXDHzJUQe+eypyjSajBDcEwGjSrHU
 cv+qAFm7jnu4jqT39d2fdg2XXoavl2ikzwYsXPnTm5CWSHBuV7C2WZfL3qX36pq5buRK
 T6Viv+GdtWrnFkm9o7Kdqy4j2KgeUtxoPOqDQ7CjMesTA0ikvYbZETc0hYRLgWtEKtET
 ijVA==
X-Forwarded-Encrypted: i=1;
 AL+hErGwAVUb0VMRNmEEC5pXUs4KexUOiT/lTkqtqJemylInj5fzgx8fLPNYhEWdeHD6FNhBpQ5i2//0p0o=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/eaDj4qihSX/C4pA4W92yCgcoB6sTs3bsW8ZshgzMA1zfhAK7x
 4Q8+q7EPXksr1a8OY28pjHRcmeXwxWgSsB9V3fLAzlqtq9uVdbbJ2Apq
X-Gm-Gg: AZFdTZdGlib4sKtyV/fzDcFOOB7swtaLGlbjEeGzbgdH9LDu9qnl72I8UkP77xYbRL6
 KkKjTb/NHr4kULiyekAquM5i59gKqiaoGw2QSy7OtdGFYVpUoRcxDXwN7xycBzT9ZexRmYlL+3d
 znrvhy5G6QYrtjoeHEXaPJ6kIkF/crfJphYwVrY2B0poYGwNNFoWD/LCwHQMJmPaXc6h4mdHWsc
 9H1282pP5wXMR091bI0DqJnnOcrK8VSWjdpaMipfYZ76R+yd/Xz9g2GjLb/pDjcgha/gS+0ZLs8
 1kIZyaB70sBhr/7CCbWyKWhOJtcKz2vtgEuCjD8p+q+35YFu0TSGRQRrlY8Tf6DS9S+EXQucjI1
 8kvsZUw1XWdF7fqnlQv3h3jQm9Q1v4mFfsqv0VcOObOljF4jnXRr1X3fVx0gElWN9xiUsWQSYXh
 tOq8quuSaKXLhR8v5XyKgW9lslrjqxKVQUahrUrXpMjNzrWoqSIiSwUkuiY71wIalTistaREFGi
 mk8Qk/3BAJsc54+wMU+knx8e76uCe91dahwqB/YL3qEkM92KSRwSSarxIhAUh8+eVJotRv5fBez
 YsXfLbmWonMkJC3/yWXZCtQAeDM3NPqT9+4eIUZS2CghazfoIy4v9R70E4y7tG9TvtSYCCO4Uo2
 iIwqgF2Q3jRKU7zHmeCIe3wOX9UcA+9qJuISqTLyajYPtRTSRVOD6x4KQvywuhPPAi4c=
X-Received: by 2002:a05:6820:1693:b0:71b:7d6f:d3ff with SMTP id
 006d021491bc7-71c62069346mr8201591eaf.0.1797302820062; 
 Mon, 14 Dec 2026 18:47:00 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa3eab85sm534261eaf.13.2026.12.14.18.46.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 18:46:59 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: intel-xe@lists.freedesktop.org
Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] drm/xe/lmtt: Drop the VF page tables when allocation fails
Date: Tue, 15 Dec 2026 02:46:54 +0000
Message-ID: <20261215024656.2457061-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:04:33 +0000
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

When __lmtt_alloc_range() fails, lmtt_alloc_range() frees the new page
table but leaves it in pd->entries[vfid] and in the PDE, and leaks the
lower-level tables that were already allocated. pf_update_vf_lmtt()
then calls xe_lmtt_drop_pages(), which destroys the freed table again.

Call lmtt_drop_pages() on this error path instead. It clears the entry
and the PDE, invalidates the LMTT and frees the whole partial tree.

Fixes: b1d204058218 ("drm/xe/pf: Introduce Local Memory Translation Table")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
There is no reproduction test: the path needs an Xe dGPU running as SR-IOV PF
with a multi-level LMTT, which I do not have, so this is compile-tested
only (W=1, x86_64 with CONFIG_DRM_XE=m and CONFIG_PCI_IOV=y) on 
drm-xe-fixes 705ecb07a5fa.

 drivers/gpu/drm/xe/xe_lmtt.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_lmtt.c b/drivers/gpu/drm/xe/xe_lmtt.c
index 8a5a434931b0..c97a3166d5cd 100644
--- a/drivers/gpu/drm/xe/xe_lmtt.c
+++ b/drivers/gpu/drm/xe/xe_lmtt.c
@@ -479,13 +479,13 @@ static int lmtt_alloc_range(struct xe_lmtt *lmtt, unsigned int vfid, u64 start,
 	if (pt->level != 0) {
 		err = __lmtt_alloc_range(lmtt, pt, start, end);
 		if (err)
-			goto out_free_pt;
+			goto out_drop_pages;
 	}
 
 	return 0;
 
-out_free_pt:
-	lmtt_pt_free(pt);
+out_drop_pages:
+	lmtt_drop_pages(lmtt, vfid);
 	return err;
 }
 

base-commit: 705ecb07a5fa51b70b6abba800817daebe93571c
-- 
2.56.1

