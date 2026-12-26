Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D293606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKkIdLLP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 742B310EA08;
	Sun, 27 Dec 2026 17:22:04 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83C6510E7A8
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:19:24 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4f15e363f36so766736f8f.2
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798312763; x=1798917563; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5hPskjxUG1/wO+AO27jqqSF/ILhvMwP9Tjg1/Kp9Nug=;
 b=RKkIdLLPXcf5+TOIE9J2zI8jNYFNHIebLl2c6ez/+YVXt2AM92jn8ZYN8ASl7UTb7a
 xxDK0C3WvNRtGMzoy4hxrVhxn51EQsJjmnBlLZta7aO1L+/Bx10iE2UP+PlXqgv/6N5z
 Btsg0Mu+v6CY+rOLTlBc3AiwzZ5pDd6mnoNh0eoDtMwVWn/o4VLNh5atG0n70PgYEjYy
 trG8o65IKFFDXOgyeleGPCJJIFuf9VL6FGX6WsafWhW0bP11SxT1p7E7y8Sh+jjJPyHY
 GZY61rOmtJtDltkPW5/uC22BH4F1rEvhUIzv9KZcLq0U4/C+4gF7fQTf0yKKkbXLqdM8
 W6Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798312763; x=1798917563;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5hPskjxUG1/wO+AO27jqqSF/ILhvMwP9Tjg1/Kp9Nug=;
 b=wc7beVnB3FMztpbxGFobhNMRm2egj+M/x/YnEwCIsNgxMaDdJyARc9cTusmGN0xeSO
 9EXp/lcDnvdFzrdg+t8CwWHjz/LrCSvjLQ1PFMMSmLc72vjVhQpphgecG+eNfJX/8NT8
 0poe+mAO0uZjQ4z1zzR2oqrSfSgQPG6irI++Z90pEnzWy0RRcJtrVKPAnwaPGW4zZZVX
 VPTALHG2eCR/gGtc+apak8KksElkZt0VDgESN9wfkj6RLbUjPV4V2R/ym4KBYsP5SyB2
 pAljne1j1bkW/sVsTyADVfEv/1BlEVm2SB2XNP8I6MpnSFAzRc+5MOundf7g4qgJGWx1
 RjoA==
X-Forwarded-Encrypted: i=1;
 AL+hErHH+E2GLCTCpwB0KACSRF8uQIA6hzQBEVqAEUy0faa86U6vtVDSlwLgP0ZSHm53Dj1VB04K17Iraa4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHMZ1da3AFB35znlZS/dZnf0QtaW86vj49BNC7W79QFNqNpRH/T
 +D69rdl09OPEKeHNb/yroqr/O0cMw5adSISE10zIpkTvVdB9SHGe/Dr0
X-Gm-Gg: AZFdTZf2crcIDhSXy++2YGFnXgigUJbN/sXE6Vfkm/02w41jx2JL1OftKJFRIWx5ZQ6
 NKLRKdIBw4D2P8svT/yCpaY30zDk98Siu/xID/zcltnil9cVUHnc6xHEr3WrdQihGEe3C471fOi
 pU0rKtDNcst/UsDZM25BL5wZg3Vm9gu6YetGKyBDvLNM3/8t3rdli4Z79YUIS6P40qZaFFlZYQg
 dxx6ROysPaf+fFw73piHsjUh6ma5DMyooPkWr+BF7MX/X0yWECz6zhGrknyLCNxZK0CjGgTWTaa
 qP//3XBprcla0mddqvpfiGGxFeVqqWXHFTENLKOm7Wj81zTRexgORLbE5dsNTSQWMaXhSybc0jF
 myt/Yr9duwe4jK10bvUWMs4/CYyZZGLIY4VDNIuv2GXRgHhRWL8sC6vRZ9BwWrptwgL5ilA5h14
 jlzE0VYtddgJOMk3PBd3EAk82hKpV3t3syCauGiFJpt83Eoiv8fnC1rY0GgHOJSbntBhzhUpeY3
 5/WH+lJVCWuZQ76EhzkbYeV0Bo0kfp2YUm2czOrhaZY1jtcebJMDTiudsxgi3BV5AHIMhaOtuPp
 VdMYB8x4cwR0FnuzRV0fE0cD+npH2WXpbyFWgoWgrcJ8WoNJr7TnSWZApEt0S1CTgmXVmeJxrXw
 Csmu7R8OU38q5iYlMDpETC1XXkdHF1Q0lntOREMnBVntWA5eg3328IoBY
X-Received: by 2002:a05:6000:2403:b0:4f1:5df5:4801 with SMTP id
 ffacd0b85a97d-4f15df54a37mr6358231f8f.17.1798312762845; 
 Sat, 26 Dec 2026 11:19:22 -0800 (PST)
Received: from al ([2a00:23ee:21a0:712:7c93:4d67:a40c:a0df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe04844c1sm42087355f8f.6.2026.12.26.11.19.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:19:21 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: "T.J. Mercier" <tjmercier@google.com>,
 Yonghong Song <yonghong.song@linux.dev>,
 Alexei Starovoitov <ast@kernel.org>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Sumit Semwal <sumits@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 Qiliang Yuan <odys.yuan@gmail.com>, bpf@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH bpf v2 0/2] bpf: Fix retries of the first buffer in the dmabuf
 iterator
Date: Sat, 26 Dec 2026 19:19:04 +0000
Message-ID: <20261226191906.37326-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aaron Lloyd <aaron@iterationlab.io>

When read() fails for the first buffer and user space tries again, the
dmabuf iterator can leak that buffer or output all buffers twice.

Patch 1 fixes the iterator. Patch 2 adds a test.

v1 -> v2:
 - Patch 2: Check that the retry reaches all test buffers (T.J. Mercier)
 - Patch 1: Add T.J.'s Reviewed-by, no code changes

v1: https://lore.kernel.org/bpf/20261226151801.371978-1-aaron.ilift@gmail.com/

Aaron Lloyd (2):
  bpf: Fix reference leak in the dmabuf iterator
  selftests/bpf: Test a retry in the dmabuf iterator

 kernel/bpf/dmabuf_iter.c                      |  1 +
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 23 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 ++++++++
 3 files changed, 33 insertions(+)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

