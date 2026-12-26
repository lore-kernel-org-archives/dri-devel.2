Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87487606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQcZl6hQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59A5110EA8D;
	Sun, 27 Dec 2026 17:20:10 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9719B10E0CD
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 15:18:26 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so28635835e9.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 07:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798298305; x=1798903105; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yceWTYATR9LdGJ6lfOdleQrVSP8gjFmdZv/Ri/Mp8DI=;
 b=qQcZl6hQ1lUSAAY8YuHC24xKfMOOaLLZ9DUpG3Xm+rvKUfkWr9kuJlWgGKv/bJxYYC
 sLHXztF7kkUCbfUzHk+6r+mOdCSGr7TajTjkNDwS0s8Gn1FId6bPkHpI4BPeHfLdhXLH
 qEMfvIiJhblRgo73dcFtk3XUtqaGTSQiYOj5yC7a2uErsArplPDRIdOejh6KnQz331tI
 ZcalAKbCUYXJz8iWC03aHUXx21dzl1b2lSArXktwJ4zpgy6swuhuskIpFyGraAx+OEnO
 yd4+BiZkJSS9COx/RLRS1WBc/gsXYcJU/VEfRa9ivemVRSmVX0peScUaKbFkKJ9X8hR7
 p94A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798298305; x=1798903105;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yceWTYATR9LdGJ6lfOdleQrVSP8gjFmdZv/Ri/Mp8DI=;
 b=sqBOvJtL+Lfa8vGuBP7HNhTP+OlPfUfkgDtzfN1RsG7DHTfdLHVcGjdN4Xuu0rUUXg
 kh7HpWifKsxm/nOj80vBZWpoSPsNb61xnQ3CNOV9I5OOiQiBrrizhVqxmUY0LaqMBVBb
 q/SeDLBJDz8SJTHjLR7VKk1a+wC2bnIZOXpryKYC2C8OdOyfEuXAVFeLg1kP5Uvz1yX6
 YpjO8Rbucn43FnPLWv3ZAg2hmGAZW+mmC3ffZ/ci7WRGPaR+NjoBIq/ntUPmILQYNQXi
 2k3HNRxcSDUyOisbpPC2A9jXiD+qi4la1rev7uZlSSBcSsXCS3D7FajxD5O1iS8Q/pUn
 kBMA==
X-Forwarded-Encrypted: i=1;
 AL+hErHC/7fnMJ3E36v4GlOI3UWEmdyxqltt9Xv8Zmz3OR47CnY8naiSZlNOF6n6lFOifJrBEYFyo1xF1Vk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFTz3yZEz+3tcFgKAWAGZ5WS4yDkCwJU9eBeSBOoleWB+bOoe3j
 47AqYOAntm6u0lsOCW9kWwKw//JXpbN4VPL9Cx2J1+GunwQ+9GmndwaS
X-Gm-Gg: AZFdTZen1Pvlb4a6OuJFjnsJA28OKeGHVN5IQeeiqsVTOQDz71MllEf75GW0rOUS5QA
 XvJ77NtA8Qk6Cjwk6OF7MLiSHpoPBszI3OEUkuLSo+zaSRbRphiS70n82ARvqs+W/IK62oE0MAi
 HKIRuU9MT1wr/1ed/+73PPWlwWLTM9dNN7i5pQAg+n0czsIwL/CSykf5ZK2tqo1ptAXbVSeNix2
 l+4F1+8HYrXzEXKx/lmw5NYvvVOk6zQIZN5E0EgpUgx0Uvn2iwjiScRlsM8HQSuxP9H4GHvthd1
 P/2IDOiuuacKT+Sf1jnJL7QmfxVMHN4PyW4PDsEK5luQiM6hjpgeDxGQ186ZLJ95xd0Mcx80osY
 vJjXdmFXwydlnU0VIn2tOH+mthuvwIATdK17O3g5DXRVbavuqaT+A5VQsyGsPIIVdUPRX4GXesL
 N0ZKDlNFCbuUlGmt4WmwTg1MncjDn+++KDMXkmecDSPS3IwaQLhfKlWqz4Nh+h+wZmgK7N9Yz4F
 UIN0I5xDh8alRa+vlT+Jcafv31PUG/g01pYGDwsl6ll94qLbWmeOecaFyuN8jGajNr6K3AN6qk7
 oYR9t6NZtA6KMyI2Q7fik+7t3t7LZUK6qCi9CQfxZCspHOZEP8V9Fh3Ad5gF+juyTTVOYAS7g5+
 3qck3JMyI+GyTIqFPI5yceNr4TL87mYH4BSPj
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id
 5b1f17b1804b1-4bdcf8c1cf5mr257561875e9.17.1798298304918; 
 Sat, 26 Dec 2026 07:18:24 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d3a5f4sm516908445e9.15.2026.12.26.07.18.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 07:18:23 -0800 (PST)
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
Subject: [PATCH bpf 2/2] selftests/bpf: Test a retry in the dmabuf iterator
Date: Sat, 26 Dec 2026 15:18:01 +0000
Message-ID: <20261226151801.371978-3-aaron.ilift@gmail.com>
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

Ask for one retry of the first buffer, read to the end and check that the
next read() doesn't run the program again. Without the fix, the iterator
starts over from the first buffer:

  subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
      runs after the end: actual 5 != expected 3
  #135/5   dmabuf_iter/retry:FAIL

Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 20 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 +++++++++
 2 files changed, 29 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
index 1a5dc1adae73..f6f1acb1623c 100644
--- a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
+++ b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
@@ -265,6 +265,24 @@ static void subtest_dmabuf_iter_check_open_coded(struct dmabuf_iter *skel, int m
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
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read after the end");
+	ASSERT_EQ(skel->bss->runs, runs, "runs after the end");
+	close(iter_fd);
+}
+
 void test_dmabuf_iter(void)
 {
 	struct dmabuf_iter *skel = NULL;
@@ -315,6 +333,8 @@ void test_dmabuf_iter(void)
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

