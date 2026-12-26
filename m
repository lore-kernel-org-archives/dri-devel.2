Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A77606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 18:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ar1MlK8H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EA7910E4A5;
	Sat, 26 Dec 2026 18:38:49 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE15410E4A5
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 18:38:42 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a018493d57so266485e9.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 10:38:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798310321; cv=none;
 d=google.com; s=arc-20260327;
 b=ebWpmEhcWeKvkD515C9SrpdESErX3a8NCS5KV6sfUBOaHNjyuRE5a/kZGzITVUlF9y
 XYweZpM1p7UalnA/d/ZPdgLnK41cW++1KJTIOzvsRdaAcl8KI0sA5Rg427vHKojlWWs1
 QVmxJ4VhZWsSJXKupJIhcqcv9oY96djuxRgVKJTJSUD2jjyP4QfhO//fojatUnrQGB0d
 Fdd7VYbQJWewFIwH1Dk19UxnCpKVF9QQkSzpyzC2PbRYXc8/bNmjC1RwWwqu7Dii/oLQ
 sg1wnWFnD++xujLDhSNrd1f/8bhXoxqWrS2uY35POz+GRFADfqn9kC1u9164b9Jm6McJ
 JihA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
 fh=1WhEGJnJCY+6ubgGro6J2h4m8/ZsPY9c/7vZCrSuAVs=;
 b=ZuERAbfKOnRcjwS/xQ9pGcX/cJiyRiSlbvwHuN0T2riFUmrvWS781gdG9SkMIu6dVD
 Ey2fWWJKa92Miciy9pMDemUIJ/3dnNBjveo+Jk2sqP26+3xkFn/0zLPxiJ2woW9Bk4nl
 uaKcwrlxKb/aBFrEGm4zIs5LaYvMfoC+Jb8e4EoWKvYWwHxoExRwKgE6HrF1bdrfXww8
 0xgQp5fS0qCfKDOeFd7HUJsxWD/WIcVXZrhS2QA50vFpY+EuSHhGhscEq0VPZvYHNOt2
 E2W8cG8ywkQ1cXkF2s9oyJaYpvrMSq5uP4LuQP3juZXp5+1bDFn4l/syylEkgYyYF4RT
 uC7Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798310321; x=1798915121;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
 b=ar1MlK8H/+YagYb94ApLmpV2PvlRM8mBJf0BuI2vZtTBuFK7op7kVdOiQN7C8maJYP
 ydiniI1X0D5FsygqTDyqMuSa19PF3REtDyZ0ZanvfoArVKpA+YW+k6c1PkE7E+a8hRE6
 YUD8+y0rtfbeV12HiNpLZsFy155LM8NXTm+ANqzL9MzCpVLGXAIgBBNnIJDO3L8ckkLr
 AKSDjDptsZ2nWkexC/+/AWG7CubvGC2C3HM71ngt6QT4W6TCh6iRCRdWm+IH3a5N5wig
 UXXaxreBfWOMz7fqg3o0CE+8g6TaNlvaZvKQ5pZDnKZ01g1LiwGyrYZ4HvjaWJzOVVWx
 Thlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798310321; x=1798915121;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
 b=rjS0uaE4LvCgrCX/Xy5KsOSH7n/0aLp3hzRO5/Tl7tj0P+1IEzByfrrmYHMpCCn/X4
 u2Tb7bYY2tmKoM9HTWGqv17i2FdK2luabFSN33u9RNfx2EGI4WeoQ8pg9f5kok+6DvzE
 cwq8sr5dqHaFnmAhpCybzWzJNs9SFYn9bRjO08/9/TGaUffJ82yZEO0HaoovYyyqNLmB
 h2jq8+m+myvlsr4BUplnvD7vRNwIyJwPHi9cU1599xvfSSCDsDAX01l25CEuDaZ2Uvvp
 R8nur/6A1bJG55jV54gKGnFnl3tvGrsLsOr+NRsn7yVBFwzCttz6GiYn2+BHWk6iqDbD
 TuIA==
X-Forwarded-Encrypted: i=1;
 AL+hErHlsgAqFFPq+pl7uCdFn9Gwuy8RedrDBaR7TRuDSaoenIWCm8KVwIUjzHTf56f8kVu/Ym2q/o10Gc8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG+5IHuW8bbzIDaNeqVHQsqVhdM5MYGJOX87uiTCv6hW06rxT7O
 ADOhJ9Sn5wtgjH74/chgqezt9tzqYNtsbkXbJ1F2/25wOTpE4F8t9qsYJdSGO2MAtWZJNIdyOWv
 iSW/Q6UwUOOQUpNaUxfrf6MzlzYKL/9taNdIPBTeEKp8b72RxPoZFpvEi
X-Gm-Gg: AZFdTZfIsR+gKWtBbbuTkqjsrbkV6aO6RE2A4mYImkAROGK6YM32Xo0nAU3+UOXpyYT
 AcDB4OtqrHvm5NeM0TdZ6wzt+GIkbgs3Kq3hu90wubj1OcsV+L2gVImtKIjlQGQb1QlKe/vEhhP
 a6NZ97B2buWrDun5VG4wMXrDgqiwlU8EIbEPGlAbbbRYJuPWcw5A4WQDbfcKauXI1ep1+rlGiuK
 HMBOmbFScBd/R661RTeDyOl/ZOizoFxnZtx+n0TQHxegJZl5q0wECDcvMWw3iCrcKvot/uJlX8k
 qQAzLiSoxdbkbaod9ciPfPanZtaCiyZVuoCbud3G7dOk5moEGB8/6taJHmSVUBm1IRr3ZndI5Nf
 rqvMUQNQHXnBHGExeQuHOndM6vnSTKQuZLcJ/BzGHeB9HoEDFn36Y7fpJh6m+sXEsE7q0GEzMmF
 nqCQnPuyqckwtS/w==
X-Received: by 2002:a05:600c:858d:b0:4bd:c261:8b91 with SMTP id
 5b1f17b1804b1-4bdcde65b26mr1824565e9.3.1798310320790; Sat, 26 Dec 2026
 10:38:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226151801.371978-1-aaron.ilift@gmail.com>
 <20261226151801.371978-2-aaron.ilift@gmail.com>
In-Reply-To: <20261226151801.371978-2-aaron.ilift@gmail.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Sat, 26 Dec 2026 10:38:28 -0800
X-Gm-Features: Aa3M54pMVshiOkIMIApSffP1VbwZKAnmnTIbpB9gzy_8Es--Is2NI75G3SPjjv0
Message-ID: <CABdmKX2Phh8drSTU-NDy1CiV1yTEw8tjBU6modY-H7GPa_-s3g@mail.gmail.com>
Subject: Re: [PATCH bpf 1/2] bpf: Fix reference leak in the dmabuf iterator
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

On Sat, Dec 26, 2026 at 7:18=E2=80=AFAM Aaron Lloyd <aaron.ilift@gmail.com>=
 wrote:
>
> From: Aaron Lloyd <aaron@iterationlab.io>
>
> If a dmabuf iterator program returns 1 to retry the first buffer, or its
> output for that buffer overflows the seq_file buffer, read() fails and us=
er
> space can try again. dmabuf_iter_seq_stop() has saved the buffer and its
> reference in p->dmabuf, but *pos is still 0, so dmabuf_iter_seq_start()
> ignores p->dmabuf and takes a new reference.
>
> If a later read() stops before the end, the saved reference is overwritte=
n
> and the buffer is never freed. Otherwise the read() after the end resumes
> from p->dmabuf and outputs all buffers again.
>
> Advance *pos before dma_buf_iter_begin(), as cgroup_iter_seq_start() does=
.
> If the list is empty, later reads now stay at the end too.
>
> Loading the program needs CAP_BPF and CAP_PERFMON.
>
> Fixes: 234483565dbb ("bpf: Fix truncated dmabuf iterator reads")
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
