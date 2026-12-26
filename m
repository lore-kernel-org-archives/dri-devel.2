Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C75606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIGtZ8Th
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4473F10E5DE;
	Sun, 27 Dec 2026 17:19:52 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 31FA710E2FD
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 15:18:22 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so29735315e9.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 07:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798298300; x=1798903100; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yzvpG1OTgpylyB+xWAPB3VJ8W/LT/Gojjf9SU529NRo=;
 b=rIGtZ8ThWPgIjpQWB/ux6+QbQs/Xh99qPWt8MNiUb4OZ0YHxqUuo3U2siADAgU4NlM
 pMby8F1hRy82i1jTb7IaaDBwBe5klcKjEVOnw9IdTQSNggtv7Nw2cqTTzUjt/Wm+Xees
 imdhcGstSwc5nf4onYAgJPf17fkHoyH5vbJQfPFLkF5XgQrsaC6YDXOtrqAIoawzO3Gl
 vN+cFfXIvDU0vdJQ7SRMJB3aH3jFyNOdnc8ltWM6h+40M+yjmGUgJWu3CuVcGuZFIB6N
 3Aaqha8Q7S4k4ew8aFCdJgqUwAZOf7NxMHOcu3BdIfZW//4lZWbmmoy9UBWE/q7na7Ls
 NxTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798298300; x=1798903100;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yzvpG1OTgpylyB+xWAPB3VJ8W/LT/Gojjf9SU529NRo=;
 b=06hQ7zFjasiZP71Lxua+PLzsVsZ5JMIL7NxmGAClkoRoUWAUGJ/jV+kb822AiMMCSR
 yhIjZy2swxpAFkDnQu8cZyfvJ3TMdRuz3rvHLqb7D7mmy/XGfVQWFDmpjmlkTgyBLkXz
 YUwXdqGPWJ2f0Q5wGj3GDjFl0UZFcPylWPhIUMwxQY5GHFEGYc2oMWQCc6Jz02JfHB5G
 7KraEfH6Ij2aBhZDjxdHiPYfkaZkm7N313PPYk0zlPb4gRWhI/Y4/y8htK7gkwj2xp1Z
 zk06SeTpveDm0Epn+KTKEequYN+GU/vjLVZQX4eTkaKR6EVz+RN/GzddkfynxfkBY2K5
 vopg==
X-Forwarded-Encrypted: i=1;
 AL+hErE9frHoIrZn3zAJkqWwHwA5CpNeNtqMdU8qEPOvH45ieTvrfPG0Gx4cNZRZLFCMCo9G4JwDxzZBg30=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGi906sMEfclViOGTuumhn4qt3sUud25HDscxcAv2lJDSWsxEoR
 X1kGU/kjH6C6DxZdsPE6shY/is0uLspneI3fy0NEeB9hw5zZZj2hSucx
X-Gm-Gg: AZFdTZciwv+P+98aF1bjnUWdQyiBx5ka7lHAGMRONWZCXh0rQ0xZUJO0a+/F/3f0HMH
 3E4/vWI5u7PzOkyeKpSeEyLzgc2zZkPTw3JI+szbkGXD2UgcSj2XI6HdVjsK6exzwjxobdRXCSS
 MbtEIONMXUtOv5338ZMIac5ddynzCg2FdCgtxYVsHtuLQu9Ax0nN8gv+oaY7gEjDjsdMfg0hNIr
 v5KAMAHYCnq2MKYQx+tei61cwEWNjx1QToMKaUrazCgwpfYKFgStvX7SpyVPOV+P9kDnmsI6UJ5
 f9ddLBNiv+V5++BjayjcCcat7L0aXtkWJD6iu7KWanZR0NwUQh9QcCq8wvt9uZadkh4bxbJKtBv
 TlPi7KCExXxbbtvbli5sKn/k4br0TfWLsA9s6hKVZrCsggZyRLLkrZrprx6AsEG7A0Xv1yzsZgD
 lJz0PlR6j0ijlTxHY3L+MrFMxNF7BSUVIsLeXfOZjCZPbObpVcWzf01jvHTqIOkTLKu99QnvgyR
 7Hh7IbFKDuguZZkgnHZ3qzlc1LlxnYeIOCdZ9BkoF+oQj1ji2T/2xLAk79D/7loh1kO0BlX0aI8
 fGKObFCScLmnzQ74XC5NiqYkuCDbCvKiBfqcvS3d94qZvn7RTy9AEalGdfag66rzzCZuMUvi++G
 aI62z0McZ7NISx4Zb9cnhPGAeFNDN2AONQz/ZGf7/tRQ/PEXLP2DP+VyBxA==
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id
 5b1f17b1804b1-4bdcf8ab6c0mr256794565e9.13.1798298300643; 
 Sat, 26 Dec 2026 07:18:20 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d3a5f4sm516908445e9.15.2026.12.26.07.18.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 07:18:20 -0800 (PST)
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
Subject: [PATCH bpf 1/2] bpf: Fix reference leak in the dmabuf iterator
Date: Sat, 26 Dec 2026 15:18:00 +0000
Message-ID: <20261226151801.371978-2-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226151801.371978-1-aaron.ilift@gmail.com>
References: <20261226151801.371978-1-aaron.ilift@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aaron Lloyd <aaron@iterationlab.io>

If a dmabuf iterator program returns 1 to retry the first buffer, or its
output for that buffer overflows the seq_file buffer, read() fails and user
space can try again. dmabuf_iter_seq_stop() has saved the buffer and its
reference in p->dmabuf, but *pos is still 0, so dmabuf_iter_seq_start()
ignores p->dmabuf and takes a new reference.

If a later read() stops before the end, the saved reference is overwritten
and the buffer is never freed. Otherwise the read() after the end resumes
from p->dmabuf and outputs all buffers again.

Advance *pos before dma_buf_iter_begin(), as cgroup_iter_seq_start() does.
If the list is empty, later reads now stay at the end too.

Loading the program needs CAP_BPF and CAP_PERFMON.

Fixes: 234483565dbb ("bpf: Fix truncated dmabuf iterator reads")
Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---

Please queue this for stable.

Tested on x86-64 in QEMU. With four buffers and 8-byte reads, each failed
read() of the first buffer left one more reference to that buffer. With the
fix, none are left, also with KASAN and lockdep. With the BPF CI config,
test_progs, test_maps, test_sockmap and test_verifier show no new failures.

Kang Chen's series for the open-coded dmabuf iterator [1] fixes a different
bug.

[1] https://lore.kernel.org/bpf/20261113035640.948458-1-k.chen@smail.nju.edu.cn/

 kernel/bpf/dmabuf_iter.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/dmabuf_iter.c b/kernel/bpf/dmabuf_iter.c
index cd500248abd9..d3c1733e0530 100644
--- a/kernel/bpf/dmabuf_iter.c
+++ b/kernel/bpf/dmabuf_iter.c
@@ -34,6 +34,7 @@ static void *dmabuf_iter_seq_start(struct seq_file *seq, loff_t *pos)
 		return dmabuf;
 	}
 
+	++*pos;
 	return dma_buf_iter_begin();
 }
 
-- 
2.53.0

