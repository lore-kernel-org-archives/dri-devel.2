Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F10606A322
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 19:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e2WViipK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3F8510E2FC;
	Sat, 26 Dec 2026 19:54:35 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9822F10E23D
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:54:29 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bdbac6d6ebso272695e9.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:54:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798314868; cv=none;
 d=google.com; s=arc-20260327;
 b=bkK5B48y3SlrpgCw1N5HlhpnDU4tJEqDYl+S/x/9TxGx9Z97n9WG8cwVEUkQaH8SkO
 PcCBGwbRQHSmjPsCFYQFr1qfTQ6plt86ZwkpA90ogCIKZQu7ZzEaWyUD7RSKhVa0hiTp
 hFER0j7Y576NBCA47+XWqmtEjebsLSYLbAkTPwYOe7i4Qpd1bAWRmIwrZgGOxOM90boh
 wXLItQvFu39TvEzqvmmMVYUiaGogs7HztLKnQHVjPO6xnZgEWlGGMNb6amQJoAA7bXGH
 qNKyS5I070lvY39PUBeD/Jws/2s3ArDlnMV/9CGk3wPyzpSOBgkPTsouOoiBO+QMUFFH
 r65g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
 fh=9IwzGiX7KN1+BCJw3U4GAIBgldPLpuHt1TRx7tzDkXc=;
 b=AqF8yuEL9D1KX9AsAhjrf7cxiiS0yWJosyUK18RUkluWOxlPLpog7snuibAjqpWIKG
 SbQy3KIGgDdCtzKi8T9aVOiE0A96pgxQKGkwbUFLRLOcCc/Uh07rZjuNySc5fcRtmzfQ
 TK4ToXF/5Vu1zKEH8RY0hlxBT/UladBcqAmCGQ4M26iAJOaPQ5Bd44ZLumP8KgldF5Bg
 xywI4jMP7thUcz0o7A+sAgeoUfQwx1UPdA0s48RyGN26K0lrOCoCVEGoxnoYVv3MhPH/
 VJR8DV192itgADttdu2LD0/YeneO5fRA81lvhIom31Dt+nPM+wlYuu16LbknBQw9cEX+
 TcXQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798314868; x=1798919668;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
 b=e2WViipKlCTuWPMWl7bpzYc+OVxpEvXQxig/GAbrup4G3K6JvAbMJNFvi1x+z/LNnf
 +Bocr6Vk/PhAUBTmQxtshVBff1lRRPYU3Im1Dp/ZBNKFjct5Cy94M8lHuobiGSSrrRTX
 y3M145sP9XBXmJH593zTqxaOPFy/abxc3TIEbsEeaPSzYg1rz2NoTtXUojZk9uzsGJyQ
 uYvtiNArxIzqepdy/DGQ6lZhY/PpUVqFPWlwXH8QjHGUdo7P0rKyK2xPwV3HIK0CDWM8
 Iu2BLd7u1sDa38FVUAkxWyhLt9kpsfKDZmCaYy+0myBR2Z9900Mqa/OUbxEN/MkI0Fi8
 Pw/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798314868; x=1798919668;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
 b=hAaafQuhoXvPhUdxcFrZLwsVE2fNXyirNAhVD4cDB96cSBMzVBOEnJxxOEjDMifffO
 OxZPCcPGi8WrLU2IV4ZVvnU+aSvjK1OvToKth5xNR1tOdbNxWT4rPJRg/ReKyd/AoTBN
 7xIVUP+0QTzPgBfL9CIe+oH4+/Z6AebRVZM1pKKxbuidB4fEaKboKsb6z7xYQSnoVmTA
 ojLyVzdMQ/piZCVjmrksOM13BbiYMmpEzODDO5elIa41NmYKavxLdWxBJUcOjay4dJYn
 0N/cP3+ygH1QBIrMcXCBbg6wkQ2QP6SzJEEKmZ7jkVEE9PsP8c3kT+Zg4teGmMY6aUkj
 nUHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHr+VJmn4Y53VsSnjWT9y7ihVEiLqtvo660or9InQ0zBKxP6TEgIs52aZzQm0RJELPUO4WkfV5h4bs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEDH/pmRJ89U8T0x0UVbGlsyiqgMiO+If/HYjVyA2DGn7WZlUbA
 P0TZ0cL6wpFRzBEr1n3rlQTKPrJ8Q3tu+bdHnITKFXtTeUmgjpGwqwwSijhsxyuiXIt9/kQ+xuj
 4GyyQpaf1KoeZp4vbORIHLDcXY/1GB7UhMEFbL05Z
X-Gm-Gg: AZFdTZepNp2N4QIRpg4hZ53fgWAnXWpDXeX2ycd7eR8ajxv5UxLtcrMpHas1bvVdpyF
 IUzO63nAF/GWaRjwlPRsLbdrVMyI0bKnpJFbEabjX2DgIWmwyhgWudqv1BWD0HC2PLjMKqXMV/t
 gjUC9s/weP2+HsLOfeoC/72yEoiy8WH18M9YhI8jQJ+bQ3JMI08pLtzP4xYgq7WOlz/dz74HjFd
 LQgZfp3/0+RbUPLByqT/s9YIaWmwzTQshOIWuUojb919HatH+KzvqFPiw9kPKAHdW1FkEBNi2oA
 +rgpIGMaesbb4tVFdJvsmJZa36650BWyFBW+8eUFodCfuPq017ORxwTApTs57h/Z9Kmhywfyu2g
 EBZZTmao9THWYRrpp6/Px6tdGsjVdQc1z4fXLn4HKSIdvqygbfYV3+LGthMcnBVFvZbCsUSDyAV
 XPJdhJvoKAJhr//g==
X-Received: by 2002:a05:600c:848e:b0:4bd:cb68:e1fe with SMTP id
 5b1f17b1804b1-4bdcdf7633emr3318225e9.12.1798314867567; Sat, 26 Dec 2026
 11:54:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226191906.37326-1-aaron.ilift@gmail.com>
 <20261226191906.37326-3-aaron.ilift@gmail.com>
In-Reply-To: <20261226191906.37326-3-aaron.ilift@gmail.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Sat, 26 Dec 2026 11:54:14 -0800
X-Gm-Features: Aa3M54qeNjbKME7iR0XADQKf2auhfSn_bgdHTJJjiL5nBXX4q9rshjw7I7wE06s
Message-ID: <CABdmKX3jzS8Pi=WYmiJTG+jKoSzEPw9P=9qfu_DuAuGCu1Jb5w@mail.gmail.com>
Subject: Re: [PATCH bpf v2 2/2] selftests/bpf: Test a retry in the dmabuf
 iterator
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 11:19=E2=80=AFAM Aaron Lloyd <aaron.ilift@gmail.com=
> wrote:
>
> From: Aaron Lloyd <aaron@iterationlab.io>
>
> Ask for one retry of the first buffer, read to the end and check that the
> program ran for all test buffers. Then check that the next read() doesn't
> run it again. Without the fix, the iterator starts over from the first
> buffer:
>
>   subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
>       runs after the end: actual 5 !=3D expected 3
>   #135/5   dmabuf_iter/retry:FAIL
>
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
