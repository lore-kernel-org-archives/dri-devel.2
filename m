Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9BD606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dr3OEcXu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0083110EA7B;
	Sun, 27 Dec 2026 17:20:04 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5839F10E7BA
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:19:26 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b76bso1829486f8f.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798312765; x=1798917565; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c6/JzYzedABD7LUMMMj8g0Q9qR2K/d5XYNAvqJ0OsLI=;
 b=Dr3OEcXul8VXw6q6X0yrQhZMVUTExmMaj1OjXYdGPIS5XjrHk6//gjJsD2zJuL/wns
 bQshr3rPENIlcT2vSdOqACkSC3DwssQyMhOzzCC7BJbGk/1O6hOIt0skoz7j+Cc2wL5R
 DEzwbRAQxsurJNRUL7RrVevvunbsPRknFcjaNdpI2SNlqzx6gpPri5SxzfEnpis15z1t
 Vq0hotFcb2rU+hI9B5wW1KlkBETnUgPb7Sl7FRKbTsM5KSEfI4kVIXg+0PeA1bCZ5Hwk
 /ZT9NYUfkY46wBcNfa4RB9IZOl0eL2GFsyckUiRsFBjUWGFLXHAZYJde+T8bRIwbYX5H
 bDuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798312765; x=1798917565;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c6/JzYzedABD7LUMMMj8g0Q9qR2K/d5XYNAvqJ0OsLI=;
 b=i7vZVh1/ieZSBUEaRXVgErfyjkf34QEObV8FMEYGG+kAM57HjW7Ux8g8kn9/TwBd6e
 9hFsW6Uvy+gmxLvTc+iyPNDEFpYHjZdvR/OTISJQYbCi5HohVfxZw3BfwZSAdm62qNMZ
 7MggKi2jbHAqd8zL53o7P+uw/MyrIjq0nkTfZw3zu/Hlw+deaSxhosk/H4qJuFEtP0N4
 ++Lcp39XtjELT2dATs5A9+9nodF9mqj+J24UJjod5NYMuYYhenPuKPIWsEWUqV/wnq1d
 TkSHn//QKoOueekCa3xvhSrMPrKJy7lrwZCmKhaheh68wYnIdGZSD4/Aa5/4trq5Snn8
 IiAw==
X-Forwarded-Encrypted: i=1;
 AL+hErEDABtKVLWcuzIe66kobbwf0PdyO0xk/d/Eh64maEizSY1qOu/mSfq8Euse7IxfeXWH/avd0TmVNpQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGdUG59pNiPLAUNxsQyc9BRvkYq7PsZ18QXGgMgr257bgb2hMf7
 WaqnSDhbh4rtWDsPCOBxB/lELJVVD3aksIdj+26F7YUmodEvEKmSx5yV
X-Gm-Gg: AZFdTZcqadgJMd1Z1YeuPo23GV2XpFeRRwYbScINK2eA3lSrCSVzlw3kj9oYh7/pARX
 YFgsgapzrVc7lgWk18wSwicTwQLtTLDPtNIR8c4PXT9CpEdYwLpPaEdjAYNWAfWgSDh3T45Nwfn
 m4YEDiUvZmyG1tXuettoLl1bNJFlphifT2reaMUbt0G6/vwv5S5co7ktYdzRZjsSEMUQtrJYab9
 Xn5La2k4oWHK4fPhLmXxrCpBWwmdWGW6ixWofKeXybaMhKVeKa6YpitY+O5nVH83Tz07U9/44nH
 l30uIaQQfDhUsntdPF2CNfo/QMj4P3/9G+d6WF/mGxHGACFzZDPYiM9oTM5SNYi1GNuQP2KuJWg
 1olqzYxlj18cZJxWRDzdXJ+Br5YCNz/4Il7d0dXUUW52stkl/mL7xagM5fvS4YjKuz4OUU3LMdw
 vtV54HKmD6NUYyrapCSmFTDZYVOaFIR7w4sb+Mxhd/d6dVz8761U2L2NpVG7+46JiG6ksy+P5//
 gXiUIyt8sLY25PSRGLudBaK2oTi77QnhHlD4v4SEnSaMpj4o8Dm+KeuAEIbBTdzGVmwIJtIgt2l
 lHbE93Ywh+l/qaxHn8rg+H8F0+RZ9DGxVfTVUgvg0PvcmsY3Xl22YYdTcg7XEvadzhDtYKXNqEf
 iPlCexTVUGICQSI7ctM9TC3EfF8IqhlNZP0o=
X-Received: by 2002:a05:6000:1868:b0:4b7:7db4:2cd8 with SMTP id
 ffacd0b85a97d-4effe8b8ab0mr25955580f8f.35.1798312764647; 
 Sat, 26 Dec 2026 11:19:24 -0800 (PST)
Received: from al ([2a00:23ee:21a0:712:7c93:4d67:a40c:a0df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe04844c1sm42087355f8f.6.2026.12.26.11.19.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:19:24 -0800 (PST)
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
Subject: [PATCH bpf v2 1/2] bpf: Fix reference leak in the dmabuf iterator
Date: Sat, 26 Dec 2026 19:19:05 +0000
Message-ID: <20261226191906.37326-2-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226191906.37326-1-aaron.ilift@gmail.com>
References: <20261226191906.37326-1-aaron.ilift@gmail.com>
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
Reviewed-by: T.J. Mercier <tjmercier@google.com>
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

