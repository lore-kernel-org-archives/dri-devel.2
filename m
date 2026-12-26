Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CE8606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:35 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F92B10EA88;
	Sun, 27 Dec 2026 17:20:11 +0000 (UTC)
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com
 [209.85.210.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BBB310E824
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:17:36 +0000 (UTC)
Received: by mail-ot1-f43.google.com with SMTP id
 46e09a7af769-86672d0af34so1938937a34.3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:17:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798312656; x=1798917456;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4nbkdl5pVZ6ihvdORg1srJ1mie2swuHuriewFDbUJjI=;
 b=oFNwGIMqTjtKDIf1VRNT0uzs9jW0L0eF9nLL0ks1rLNnz43prAaDu/tlscCu/PjEvU
 66nx6si75KX8lXLS42hFMdKUm3pWzi33AYm13zV0e0EdMkqEleY4YG4rEOwrC9yKhvXg
 XoIhVJ7u3Waf/hlcNThO5DeoFLy+TJmIBV+ZAypRhikSf/Kp7+oKgJwF8rbP9CTagGER
 pkDn0G6nVnEn8Zr8l8b6i/msQm2aBb8ggJuZf36yKcOmnc1ATAjZ2QvNp4hnDoBzRRJk
 qvhmuR9LglYkdGQhfIMbKTJKEOoX01VchANZYf4FtubwqmZNWG+auqNvd6sFiKL5cVD/
 VYVw==
X-Forwarded-Encrypted: i=1;
 AL+hErHlKrMn8RQAEfHcUd0Hv+eWKwN1yMI8ymomK6BfgGGg+jNSyhNdzuzRyfwdmGh24Sv95aOLh9C63n8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG8mROVlrZ3sziSK6h5rin2Mylj+NnHMvXCMKsRIB6DsuHCqgfA
 XTBgrHTJSRYRtvMFJARb2rfXfoWM7CsqdYVzjJkZAFn7Dlz1exP9DPRDYjrCuqAH
X-Gm-Gg: AZFdTZd3mfp8XK0k8+YBsMhWeH5zV6lGw70QxTzmGBNA4A5uKO0FvW5iPLOXqQaiy9g
 v98frL84XsVSM0FbEYLcfBd1nk3wEIWNG+rWMLJFUeVRQLNEl3JYKr6pX7kPnT2bGoH8GN5qB38
 k5Mc0ZGpZ58XJdZwkOYJiuKmx5WpWoMNicJoZ50RysFrWNFGoYr1kuZ7ULJlSfh2/Y/NulWlM/H
 g9EYkiCU4aTmhp2A1exn9j7hj1QrFmKTneezBrYP76zyz7XZym4Woz0537n4Pi5wZ1Z5Cf312kO
 RzOZHUOcAMdlQ9lTLJx9CVbZpetkMPjhiB7Wc4zlQSQeUIx/b/RvnY/jsBlg6uIs4utBc94p1y/
 Fm64kbnur98cxxXHpFxSnd6qa92Gzx44w1TLzUY1/tUwk3N2agxvAHWZXIBRHbH7t1ObDy4OS90
 44G24qR9nrKTf1Z6mSUddkSSi8PD8GUccBlcSuDjFGqCWYXBNzrKZtatp1Z/5pRfCiWqUzN2qRA
 OiwYzwjcg88/PvVaf+zEcsFkmX2zfnBBe6vSmEY1SRbJ3PBa0CFVDJfGQw/uB95qODxv6fIEcch
 T5Epz07kCSg2XLoUbINQyb9HWtWxAy29V+UvPgifeumWyNiaYk0DGREXO8K/cnVolWTUfyfoXaW
 tY+QyTrm9n/+xsA==
X-Received: by 2002:a05:6830:449e:b0:866:5cf7:d33c with SMTP id
 46e09a7af769-86684095b87mr12298417a34.25.1798312655638; 
 Sat, 26 Dec 2026 11:17:35 -0800 (PST)
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com.
 [209.85.161.50]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664cfffdf8sm22840124a34.1.2026.12.26.11.17.35
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 26 Dec 2026 11:17:35 -0800 (PST)
Received: by mail-oo1-f50.google.com with SMTP id
 006d021491bc7-71dff013abaso1297878eaf.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:17:35 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErEehiqm309MKsMz+ZO5hNbINgpwBK0pFlvAU9qtT3Wvo0iqNKdt+w8tbJ66cZ/+L0Xeb2GR1YGtUpM=@lists.freedesktop.org
X-Received: by 2002:a05:6820:5618:20b0:71c:56d0:be8f with SMTP id
 006d021491bc7-73ac8df15b2mr8367136eaf.81.1798312655372; Sat, 26 Dec 2026
 11:17:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226151801.371978-1-aaron.ilift@gmail.com>
 <20261226151801.371978-3-aaron.ilift@gmail.com>
 <CABdmKX3WemV1ZwPCp8p9dfgTnmtGoNqNg_oGYLNK_M-9uM0LdA@mail.gmail.com>
In-Reply-To: <CABdmKX3WemV1ZwPCp8p9dfgTnmtGoNqNg_oGYLNK_M-9uM0LdA@mail.gmail.com>
From: Aaron <aaron@iterationlab.io>
Date: Sat, 26 Dec 2026 19:17:23 +0000
X-Gmail-Original-Message-ID: <CAPBNqWuPwt0Eg_rzFxOGTryB0J-4FsO_WECvLb81VeLP-XiTQw@mail.gmail.com>
X-Gm-Features: Aa3M54pwItaseE2QyZ-Bm65f4BWVaQEvffHTPFWz48VthftJtxzmFdHAiiJqzew
Message-ID: <CAPBNqWuPwt0Eg_rzFxOGTryB0J-4FsO_WECvLb81VeLP-XiTQw@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test a retry in the dmabuf iterator
To: "T.J. Mercier" <tjmercier@google.com>
Cc: Yonghong Song <yonghong.song@linux.dev>,
 Alexei Starovoitov <ast@kernel.org>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Sumit Semwal <sumits@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, 
 Qiliang Yuan <odys.yuan@gmail.com>, bpf@vger.kernel.org,
 linux-kselftest@vger.kernel.org, 
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 6:38 PM T.J. Mercier <tjmercier@google.com> wrote:
> > +static void subtest_dmabuf_iter_check_retry(struct dmabuf_iter *skel)
> > +{
> > +       int iter_fd, runs;
> > +       char buf;
> > +
> > +       iter_fd = bpf_iter_create(bpf_link__fd(skel->links.dmabuf_retry));
> > +       if (!ASSERT_OK_FD(iter_fd, "iter_create"))
> > +               return;
> > +
> > +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), -1, "read with retry");
> > +       ASSERT_EQ(errno, EAGAIN, "errno");
> > +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read to the end");
> > +       runs = skel->bss->runs;
>
> How about adding a named constant like NUM_TEST_BUFFERS and doing this
> as well here: ASSERT_GE(runs, NUM_TEST_BUFFERS + 1, "runs")
>
> If the retry hit EOF without resuming for some reason, the test would
> still pass without it.

Good catch, I'll add that in v2. Thanks for the review.
