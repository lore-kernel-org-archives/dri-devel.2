Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC20606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFz+ScZU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18F1210EA69;
	Sun, 27 Dec 2026 17:19:59 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3726010E0CD
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 15:18:18 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca78bso25889745e9.3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 07:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798298296; x=1798903096; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XbLWH+VBd8uEE4tXPsCaw4yZudspcvI1edbxllAV1Zo=;
 b=XFz+ScZUnpijb7D9dYeWvTfFDfP5c7mF5UstinijZS6JOVFesKdDKq/MKRIY2MNsO0
 /PgPdeveFrVkaArU2GVB3hhNK4rW0SzkRrNDcvTWlonIDL6I2aNUfu8eR+YzZKE/pquZ
 zYIvJuZ9PuQbXHvIB1Ojn7d6W1CsMgq7HwPVPUcDNJIq+sJrzJGKppFKXwcstO98RTH8
 +9mLivX8WkuzYzvrkOtg3wkanzKYfv4b1WCuVlKYoLcA8bZH2Vg1kUT/VzDiEUTmUWeV
 rkUMrFp/LJTmLb8EX/Yxa4nYwa+iveF5MxjW6DYwK2B2uTeyUftvH79N3iqsHJUAZFv9
 lDsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798298296; x=1798903096;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XbLWH+VBd8uEE4tXPsCaw4yZudspcvI1edbxllAV1Zo=;
 b=NaGNHofCjtROU/zIEF1VWyUxl+bJbnK1z9zXuXQ/p0gXRBgS+u0Soq2e3QfHIxpwuP
 zMiVPzAlRgDH+6oYj00BICiDj7Nj1RGkcREn1zN9lkC1hKHu9m9g+VnSIThhda+jMBtZ
 yPBOjTD2on5xeMu4ujuVnchzzi6fDqi1zWZWW/54G2Tor9Yprb8QRZPdiSyW5fMtbU07
 MYtSWRj5jaqVSm9t6qNe32Hgk3lIthMgFGFMCZfZAIBkqlLfKN9xZbeHExQOoXXrSn6M
 Q+uwrhiKSXGzlrKnR2+5z4dDCJoB+8cH1IKfoiIpV9JQN+CZ4aLZcGGfXys6cAdM+vjq
 nPpw==
X-Forwarded-Encrypted: i=1;
 AL+hErEj89G4qmRpbi0BAsbcwR0cZ7D9vAw4w4jTtIQoyQ9esfPAVoxzT8G3O5h2mS1rGwXy0jOQ8RBbZgc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHo1tb67V31DDF5aN+Y8XgYveAF+eidv5F57AZ5IktuPSk8IuQw
 ejwt4zyY4ia5S0XEwsNW8S9ILXMUq2iAQ+7J415meaVh1d0Ly+815ToS
X-Gm-Gg: AZFdTZfTQYPbB3S2eSJViya/3h0MJaFZtzdBs36ViX4YHwbBujRYtRbYDvT8N0K/J79
 EfoNprIIMTr8YOkzddGhwktREUQIdErLLnpQ1kXERYp6LmUB7T9bHiIIhRJGX4Kc5ym0pWVvCYv
 29Cd8qhd3MWx8Km/hLWGUP3PbR3cF4fNI7mvVN3liJNS1KRPd7tu23GSHTqUEOMMag71fnH4M5H
 FGAUtUtDl6gMC+1mbICMBruXlJYYJRjdyBeQhKu5PXQnh+m68VwsK8DfsOtIlnzp6y0B9m4g4vy
 Mcnl0h6VCL62c34MIfQ7YCrVGnX66Xm90bMQlkAlWxuGEK9Ow2rXy7MPqxlP/ooQELUnEtvBRUv
 BXWfdI55n9KtG8GQ6279D6XhrfLDg3iihCEqv8Esd5fKx6Fhy7nbxX3hgrZjOHaU54DVq5w59Le
 XptG/1dHRq+AVkv5hZZ+Ta8SCOcLaX/B8cNC+8RuANAZWNALGtFnVOCVDA63tYvxKU0EErnOwuE
 BjZ62tpJeM9cbbIBZN6lNE1yhEu7PHq9AZ6gkfWcldTXpYhbUg/KwQ5L3M844EMPE6IhqjL6j1t
 SUVvM7LMrrqo8ndV+vBCpqq9m+QtQ+v6aPD+uE9pU2rq2XRW8IvuUuHkFS11LJZe4sKnCHPxKRg
 OTOadWsnuZ+xUwkyWhnmk07VUcbmoKW5fkR++
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id
 5b1f17b1804b1-4bdd20f7cf6mr209644625e9.4.1798298296493; 
 Sat, 26 Dec 2026 07:18:16 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d3a5f4sm516908445e9.15.2026.12.26.07.18.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 07:18:15 -0800 (PST)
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
Subject: [PATCH bpf 0/2] bpf: Fix retries of the first buffer in the dmabuf
 iterator
Date: Sat, 26 Dec 2026 15:17:59 +0000
Message-ID: <20261226151801.371978-1-aaron.ilift@gmail.com>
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

Aaron Lloyd (2):
  bpf: Fix reference leak in the dmabuf iterator
  selftests/bpf: Test a retry in the dmabuf iterator

 kernel/bpf/dmabuf_iter.c                      |  1 +
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 20 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 +++++++++
 3 files changed, 30 insertions(+)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

