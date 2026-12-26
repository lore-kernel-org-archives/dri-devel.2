Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7861A606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xdy+mDDP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 482CF10EA5D;
	Sun, 27 Dec 2026 17:19:58 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C73510E7D2
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:19:28 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4f137ad46d4so1657228f8f.2
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798312766; x=1798917566; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=swDOW1kNwRWCGqF+fjz8HVQxk/+Ih7dhq7DXFAtGzEQ=;
 b=Xdy+mDDPH3Wvq2VykdNVN3wXJeG/AUKOWokAacCFaYwj+BJ2terzKH/KmnPZo/uIPs
 +ZUGeIFpcgnshG7ogRigY6/VCqqnsnnR0BdAsGP+OO0CzMSKh1HFLhmQufNt/6W9k0QD
 rNHADEs/5lP6LzomDlKNoLNSRivI9zn95Azgbq8wbEkj1FzRW8jqeR2AuhFBZMSCwrT8
 9P+DMUFklvYQUdO74Q4KWtk0hLaZS4TZlhdSwVuK2zbyCvo5NRM0vHLsSdkWTpOQbN+X
 G8TWkKEYe7qHNnthozZ/hBump11kmwyAheEps31rr5jsgJhttp/9HzRHDk+Bph0Zgweb
 IE0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798312766; x=1798917566;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=swDOW1kNwRWCGqF+fjz8HVQxk/+Ih7dhq7DXFAtGzEQ=;
 b=BIW6IHwMjrDgB+qPEg7cHUv0R5IGgN0wQWwQb7dwAYug2oGS728ZXkO9VwxC/05/2x
 6V4oX5JN3hVficVqFwPzqgZ+nP8OXdipYsUcFEt1WD07uriubINjz+2qZqGK5Ds0AZOO
 egWTpRMzNySolzUkPi+3lc58Yx4NGZmXZXRmBViq+URwZPdqUPffLNHL2rWwVyMmhKlK
 KqJnRTjh8+CW43NSWcoTvMnBKLjgOiHVyT+YSfVEkfCrg4EMK5VpcvdTwUG61bmVoQFH
 r2tFD7oxqq66gNlYc5hb88XxTNZ3n0XMUnwD4qWFVS0qFG40UJKBiLsGJfa+Or/GCgEd
 AaNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGMsGxNrqyll2DTMaWzcWUU6yeESCyXHrxSMzyluwdTHJKVDgo2VwAdDN2PKbGT600F0tOZUFfm3R8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHu74pR7rGYPYqM3L+UN7jHL57WwUq8p7u1stZFewHW3g/+HBjQ
 CJr0pymtayz41hdfR5RDMzOb0QN4bJqAYD2dwm3XXqH3kgiNFkQIECK4
X-Gm-Gg: AZFdTZeToY3sGFH/sKJF3YHPKCzUJXxr2p+aN7yVTjd/KnLV0PBT1SI0lhyc4E0iDOL
 3UByAYr4u1awHqXQHIyWqsNJC7aNUWSIYdWCKtkq+iyxmLSpCDqBZg7mp2uhqtRHu2gsD33+fts
 PrXI1NYJod6P3GmY/AgxVor+qUdDl5rjySKEmuWJYXSxJxI4/Y0u11Xyb7B7q1MbnlVtm95Hp9Z
 iaeUdNNN8HEEPehK8/vqQk8JVQGBNu6bEdhZC6Rpo7cP+z/DInM2XI4QT8emf2cClPFn6Pimqs7
 rzvUwK+uplAQJnvCTW+z6fktlCg6N/hhoBd8fxXJERf4W7ntKwppqtFMR/TAhFhyZ/oTwQs44yA
 iK4d4ogqOyU/0Jv+Pcd8O1VskYxjLgnso2yVvtHGxObRqP2DDa24D+mj9dN2pLtLVikWvhBcJNU
 aejR3KWtQX20uPIafG1N2qkypM5JbYnAr5mXk2Jh1ZTq7XOkHdbttv44uWQEisILmtZ981InI2N
 Y5pojVwk5dn9YdM41FwMseUpAb87sor3gxv2SnoTLnlHX4ZW9/83WbtOuNXfAbamM6mxu94qhA8
 ZirNgYaHBqTooRaBdTN/Hx9BWloWd/GXCnMgTaC1V96UMy+vLb23wZQU8kCBDXFa0UWOuma9CN/
 AsBHszKS28XctT4Ne54KYUh8O93wptd21bpU=
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id
 5b1f17b1804b1-4bdcf85bd45mr198516745e9.1.1798312766431; 
 Sat, 26 Dec 2026 11:19:26 -0800 (PST)
Received: from al ([2a00:23ee:21a0:712:7c93:4d67:a40c:a0df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe04844c1sm42087355f8f.6.2026.12.26.11.19.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:19:26 -0800 (PST)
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
Subject: [PATCH bpf v2 2/2] selftests/bpf: Test a retry in the dmabuf iterator
Date: Sat, 26 Dec 2026 19:19:06 +0000
Message-ID: <20261226191906.37326-3-aaron.ilift@gmail.com>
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

Ask for one retry of the first buffer, read to the end and check that the
program ran for all test buffers. Then check that the next read() doesn't
run it again. Without the fix, the iterator starts over from the first
buffer:

  subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
      runs after the end: actual 5 != expected 3
  #135/5   dmabuf_iter/retry:FAIL

Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 23 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 ++++++++
 2 files changed, 32 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
index 1a5dc1adae73..0b552f6ef599 100644
--- a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
+++ b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
@@ -105,6 +105,8 @@ static int create_sys_heap_dmabuf(size_t bytes)
 	return -1;
 }
 
+#define NUM_TEST_BUFFERS 2
+
 static int create_test_buffers(void)
 {
 	udmabuf = create_udmabuf();
@@ -265,6 +267,25 @@ static void subtest_dmabuf_iter_check_open_coded(struct dmabuf_iter *skel, int m
 	} while (bpf_map_get_next_key(map_fd, key, key));
 }
 
+static void subtest_dmabuf_iter_check_retry(struct dmabuf_iter *skel)
+{
+	int iter_fd, runs;
+	char buf;
+
+	iter_fd = bpf_iter_create(bpf_link__fd(skel->links.dmabuf_retry));
+	if (!ASSERT_OK_FD(iter_fd, "iter_create"))
+		return;
+
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), -1, "read with retry");
+	ASSERT_EQ(errno, EAGAIN, "errno");
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read to the end");
+	runs = skel->bss->runs;
+	ASSERT_GE(runs, NUM_TEST_BUFFERS + 1, "runs");
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read after the end");
+	ASSERT_EQ(skel->bss->runs, runs, "runs after the end");
+	close(iter_fd);
+}
+
 void test_dmabuf_iter(void)
 {
 	struct dmabuf_iter *skel = NULL;
@@ -315,6 +336,8 @@ void test_dmabuf_iter(void)
 	}
 	if (test__start_subtest("open_coded"))
 		subtest_dmabuf_iter_check_open_coded(skel, map_fd);
+	if (test__start_subtest("retry"))
+		subtest_dmabuf_iter_check_retry(skel);
 
 destroy:
 	destroy_test_buffers();
diff --git a/tools/testing/selftests/bpf/progs/dmabuf_iter.c b/tools/testing/selftests/bpf/progs/dmabuf_iter.c
index 9cbb7442646e..d4da81d52478 100644
--- a/tools/testing/selftests/bpf/progs/dmabuf_iter.c
+++ b/tools/testing/selftests/bpf/progs/dmabuf_iter.c
@@ -59,6 +59,15 @@ int dmabuf_collector(struct bpf_iter__dmabuf *ctx)
 	return 0;
 }
 
+int runs;
+
+SEC("iter/dmabuf")
+int dmabuf_retry(struct bpf_iter__dmabuf *ctx)
+{
+	/* Ask for one retry of the first buffer */
+	return runs++ == 0;
+}
+
 SEC("syscall")
 int iter_dmabuf_for_each(const void *ctx)
 {
-- 
2.53.0

