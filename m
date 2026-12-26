Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5810606A323
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 18:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W9pmW+fw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B74910E68D;
	Sat, 26 Dec 2026 18:39:04 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 129B310E68D
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 18:38:58 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bdbac6d6ebso271835e9.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 10:38:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798310336; cv=none;
 d=google.com; s=arc-20260327;
 b=A87sjESFcc6Bq5DAgefSAISDCu3/mbZl/nDShODRolzv/3dXQ70hakomt4TUtL74Rp
 LTx5Jf/krE0d75Angc6BrgC5LXvcikX2QabwUjSXagsq1Xp2d7jWezq5Cca0TGSO6NMU
 kvJh/vP/7Z7hf2+rQmNVqBW73L6DLxxjYK+tzHKYiQ/O3Pv0kNzhSp/KpQffDS6QM23D
 O7lPYUASxmhVVgPV5xgNnltEDnzhrq5t3ltsCjdvTo/T0n5yAOeLGSxTrrR2F8+i735z
 6K39v8rlM3HhkzF629FxqKIbNG/s1bKqAuxDSNvXUzhcZEw6MmUu99yvdAkgIKFzmh0i
 p/TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
 fh=u9BgORf83ZfBGTy+bjs/Z75jNMDq3uHX90E1yZ16654=;
 b=J+LwROgoSOC6lQXfXxZx+AJAXBqzxizXP/+H0WEcrl2uWBj/hVgILec7DHCOK4zO3r
 SQuUZ3n+MDUsM22hIa23TtKRspIGkxUrX4ruEyztU96l9FoyP9lL5iY6yC628EeGG2Vo
 6H2KrQksPk69Gterk41GoVmpQKTutB4qNDcBifVd3y5npELm6oyjPAXYNsJHvBRMpvSe
 R6dASI9X93+8VQ3D+Hkz6YSzvvVBm8AhCz925htDfiWiYZi92ufF0jnoRfoAdbMjnqgS
 m92VDeYrLkF51RNjrrhXqe8lRhaJhGdUe4u0t6f86wViS7Us5ZloiiyxTUbItOkRyxSY
 brgw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798310336; x=1798915136;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
 b=W9pmW+fwgRJRLbIHXlJ22zlAtyII/l1gve+4WMnsk+EJeBtvWZhcwyPklEnfoDvOY8
 5ZNMfgzuPyJqafsyVU8FsEUwQ23SXIovbF4U8DKhOYrQUAxdvQ8uKahJlRyk65JLGnA+
 OuLGJRGuZu3SQI1OB62zX7LGmxzYBLygmfa4lCP6dSAHPQDm5VA95CUqyO9qu78yBmKg
 FPXOgO0Ex5BzWiT1jJ3F6Uy7kZv5EZFai+Af5c2DAyyoO64mWeOoMPkAzxa16xoG7ZOH
 LnWfUWX2YMj7jJM/Pafe7zGko4kb68hU4TFqMF6UrgwNKO6hGmZkId6kTeqkfHklMzEk
 qP4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798310336; x=1798915136;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
 b=WijGPUdQS8t7SoFrBQG1iyvMa/BLAxj3SNeMAGBhrFsfH/lGKyTV840iIUrM0HZ6hL
 xDVRWUCEOwEVqtYWico1PnjYoYsyrOhbbtzb6gygEitf8as1AHCCb+u0cU8rn1yopUTf
 FFvtuuKjG1o8Aw+qaNW+GG5kxvzyBV0NMCVbYgrDD+FPvG76luphwMoDs14kopf+t7jw
 TG5G/iikn5HuuST26lt+ypjEaTBnVUaa22YM2aiyBI77Y9OYVy3ROmqMJrfMy2/O/QOg
 yWZ2pr2psCU1JsTNjdVYp9OlTQZKb3nCriU62d5/pFJfo/6DIoKFFC+QFOKtoTktiIYg
 O+5g==
X-Forwarded-Encrypted: i=1;
 AL+hErF0ZW7bA2Ih+glIH5AUPfw3mEgZj7gPFmL6TQNoatbisQ3TEELnZtVgiFFD38xHjcw7lFB/0gtvCsc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG9ruhLR1TmUivS3hNUdHydiNR72UNvy/I8k22ZYMHBecEg5Lo6
 HyUrVI9jWHA8dCG/SJBB9W48P4Zz5HRPr/b9eAEFhUSG94LTNKi25vehX9n809FcSLOWd6ivXp2
 Z29f5zLGh3JWqq5LKHyXdixIfGhFnp09aqbS+Bq8a
X-Gm-Gg: AZFdTZdG0BReBYl/w+0tG1ruvxbsIpbd0pAtYFBUsNwZL0F/e45Lp+tS/QVF8nzCcl/
 9PFVDPoW9e+IGBbm57Z+uy2OBA/Eyvfib8osrcdASQp3EFmIdYDP2TmE7HzRATeQroah/WnKtfw
 a2uoSUeWg1+l4iDktzL4+4kbWDzaxWoLjKTheCBjO7INBwV40sUjRvCzHD7WjSqjE+W0kM4BrZf
 PYqHH5D3TjRXoN1MifHgXH9OiZ5gEPIq6zxTSe5N35mFaHs4lMVV2xAeHPq95Zo+LZvxlg/U8h/
 pmORuHdRRTrdVbZViMhFSX0Xl5Wu6Cr53ipt+inddotwpQDVUAMKuCv6WUyec2xyWyj+y7EitF4
 xOflWW+p1dDui+RPIXIfWdPBHgJCrozqxU1u1k24C6+HVDLBQ6aYo5rhD5SVQAV7gvaPaO0OpuR
 tbt0VxE3f/3RwkSA==
X-Received: by 2002:a05:600c:8708:b0:4bd:c09c:eb4b with SMTP id
 5b1f17b1804b1-4bdceadb811mr2984125e9.15.1798310335968; Sat, 26 Dec 2026
 10:38:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226151801.371978-1-aaron.ilift@gmail.com>
 <20261226151801.371978-3-aaron.ilift@gmail.com>
In-Reply-To: <20261226151801.371978-3-aaron.ilift@gmail.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Sat, 26 Dec 2026 10:38:43 -0800
X-Gm-Features: Aa3M54rc8dOSY8yT0QgBqMbJMmbRD989MSYC9Pb32WVSsNxwgIAitCJMK8i1ZH4
Message-ID: <CABdmKX3WemV1ZwPCp8p9dfgTnmtGoNqNg_oGYLNK_M-9uM0LdA@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test a retry in the dmabuf iterator
To: Aaron Lloyd <aaron.ilift@gmail.com>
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
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Aaron Lloyd <aaron@iterationlab.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 7:18=E2=80=AFAM Aaron Lloyd <aaron.ilift@gmail.com>=
 wrote:
>
> From: Aaron Lloyd <aaron@iterationlab.io>
>
> Ask for one retry of the first buffer, read to the end and check that the
> next read() doesn't run the program again. Without the fix, the iterator
> starts over from the first buffer:
>
>   subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
>       runs after the end: actual 5 !=3D expected 3
>   #135/5   dmabuf_iter/retry:FAIL
>
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
> ---
>  .../selftests/bpf/prog_tests/dmabuf_iter.c    | 20 +++++++++++++++++++
>  .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 +++++++++
>  2 files changed, 29 insertions(+)
>
> diff --git a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c b/tools=
/testing/selftests/bpf/prog_tests/dmabuf_iter.c
> index 1a5dc1adae73..f6f1acb1623c 100644
> --- a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
> +++ b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
> @@ -265,6 +265,24 @@ static void subtest_dmabuf_iter_check_open_coded(str=
uct dmabuf_iter *skel, int m
>         } while (bpf_map_get_next_key(map_fd, key, key));
>  }
>
> +static void subtest_dmabuf_iter_check_retry(struct dmabuf_iter *skel)
> +{
> +       int iter_fd, runs;
> +       char buf;
> +
> +       iter_fd =3D bpf_iter_create(bpf_link__fd(skel->links.dmabuf_retry=
));
> +       if (!ASSERT_OK_FD(iter_fd, "iter_create"))
> +               return;
> +
> +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), -1, "read with retry"=
);
> +       ASSERT_EQ(errno, EAGAIN, "errno");
> +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read to the end")=
;
> +       runs =3D skel->bss->runs;

How about adding a named constant like NUM_TEST_BUFFERS and doing this
as well here: ASSERT_GE(runs, NUM_TEST_BUFFERS + 1, "runs")

If the retry hit EOF without resuming for some reason, the test would
still pass without it.

> +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read after the en=
d");
> +       ASSERT_EQ(skel->bss->runs, runs, "runs after the end");
> +       close(iter_fd);
> +}
> +
>  void test_dmabuf_iter(void)
>  {
>         struct dmabuf_iter *skel =3D NULL;
> @@ -315,6 +333,8 @@ void test_dmabuf_iter(void)
>         }
>         if (test__start_subtest("open_coded"))
>                 subtest_dmabuf_iter_check_open_coded(skel, map_fd);
> +       if (test__start_subtest("retry"))
> +               subtest_dmabuf_iter_check_retry(skel);
>
>  destroy:
>         destroy_test_buffers();
> diff --git a/tools/testing/selftests/bpf/progs/dmabuf_iter.c b/tools/test=
ing/selftests/bpf/progs/dmabuf_iter.c
> index 9cbb7442646e..d4da81d52478 100644
> --- a/tools/testing/selftests/bpf/progs/dmabuf_iter.c
> +++ b/tools/testing/selftests/bpf/progs/dmabuf_iter.c
> @@ -59,6 +59,15 @@ int dmabuf_collector(struct bpf_iter__dmabuf *ctx)
>         return 0;
>  }
>
> +int runs;
> +
> +SEC("iter/dmabuf")
> +int dmabuf_retry(struct bpf_iter__dmabuf *ctx)
> +{
> +       /* Ask for one retry of the first buffer */
> +       return runs++ =3D=3D 0;
> +}
> +
>  SEC("syscall")
>  int iter_dmabuf_for_each(const void *ctx)
>  {
> --
> 2.53.0
>
