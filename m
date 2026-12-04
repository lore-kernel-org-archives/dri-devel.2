Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEE7606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cU2JbGhw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C927E1130DC;
	Fri,  4 Dec 2026 17:49:39 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A97E1112FCF
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:49:33 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb5b33e2ffso49755e9.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 09:49:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796406572; cv=none;
 d=google.com; s=arc-20260327;
 b=racYsTtfZnLA1m8JbFWp9OyrxvSg3c0dx6EQphfpDfAJzYK+/wYiBl7ZYCbUXeeZMt
 sG5czG5/IJY9vY65/gfguUL3yc2Arv9aDMr4QzffhB+6AoMpNGnrf92E5Rm2XbXODOiR
 2liMqmSbPV7x1Y0TJvodOOBPBV2BFu1htmgFjeDSrvQoSH6mz2mq9o0MBKw7oLQqLM9H
 B0Cv5GUIQoofUYeZzpaggYyaKxbQ+/r7fQrxsexTQ8hv9+jnRA0y+O163xIyY1CgOZeb
 vHqTY3HqYpZFzu6mrKsAgVa0PhEobl7a3RO0YSPy2mrZdod7chT6R0/VKN+8u0ubc78D
 VS1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
 fh=8DYP68Klcx9+fDi7p3oc/Qkby3dUrYe5WrDCQtNWhtE=;
 b=pKXTB9tECZHraMqANKlCQwu8E/+BrKh2R7nlS85bx2un1OMAdYTkRIM4zS/wDuk1Et
 bA2FOBRvbkmByF2nEUZ0U1Ph0880lwHuYgxP7qgy4e/OJuZslhjirSn/TUS9rJ8c/djM
 xp0WTFyVeCfkq+C4Auq5y37VotuNobMiMKmimvF0spMMPjRusVC2xr111XAOYbcRKU7O
 vtQYzdzfKwSXfVuL4DzauZJxGu7kxsT/YbV5tga8tldH/Lu63NTGYv4k3weylOXfm+l5
 qJ7Oy0KMyJ44Yt89spYCJB/v4wHscvhktemDPlsbIilqA3/5OoKhDGiHwYuNflQqaaFu
 47cw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796406572; x=1797011372;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
 b=cU2JbGhwFcLtoDiwBiXMRCqWhCLGhiuFKeqSOnOT7SJFp6aplJCayZq6rKY8FftYOq
 VbwArxDEDXTkv7BPDS5sGUAbjf1s1PFpOd34v07d+sfH8n9eWF9Mh8COsXn9+KtYqPL8
 bLetgNvL2ET3tnAI2mJJC9P+XNd+XQjvxKw/rwQrW8dS74qMWCKya/Hihx6KYK4fk5u3
 yLfoWzSjFfXR1P1wwAdWaZTH+4SrgatHT8w75K2MZn0hkggbXCG2FfZ/IDJ49an6KXb0
 d4f41d09Ey2ndVm81IRz8l0Xh+knQpDcdmrRSDGtXhJc+6ucUQWX4Ei6Q5trSyohXeZo
 gYyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796406572; x=1797011372;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
 b=o4Fvb7uEUQ/HJel8e2ne3TzOh63gLIBLDMiDMEZLqpjQH/JT019vh7Y1CRvYRgbl+i
 6FDuBhgke3CFKagrU/eXrZyQDreIUHwonxP9ScmxHARNScWyBjvq4mZ2kHbPv08JLgRJ
 +xaCM1tMke5lwFtEvnZGvd7nuth6lo81IGnqP5OmO6aHE079+Oclk8Ngkv/jgS8qdw4V
 qTlM4KnPtieJN9Ktz/BbYXD9K3eqLpCKSrvzfC1ygJiJVDFfL6VnMiua/C6fFxaRSUnZ
 nmNFnIuqR4hMkSF7oqXAYl71sZyR2NUZSOZuTBt2t0X08DdIQXIFIQXjqWCaj1GfW3Vp
 sRXw==
X-Forwarded-Encrypted: i=1;
 AL+hErGQScM337I7Dvri/fHtZMMTO5qKHyYJu6RUssdqZM0f3y4mckmXYmvLsdcMQxIhpNUB0knuMsA/mPc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z87yJbt94f+qHR9IzKB/NcCBLL6xZ+xBmQcI5er2ZO9VuNhsBDu
 WP48pxg+7WuU9jb7hC13fq4NNMTsL8FbG4Pc2O9aPIyILyQmLvp5pWMH9m3T8N0AF3iKskDM6uE
 xiS60YOHPbXrm5bT9dnV4MeQ7eENWjcupGlYxtwxh
X-Gm-Gg: AZFdTZdA/TRhisXB7kG6w+H76W5n7G69BJRNhwGScIViKX85WkIyw65a1ijShteqpMZ
 uLA4QjQEfbr5DaHsR223Yb0OQP7lYHdm9XVIX+T3nDi63r9Vrt/cTpnpZkYxuiMI2S3WMBILXBC
 KlNXg6axuGPL3kQfHqjT4w5VoG9CL4vVQtQLZLP/K3VW/Q4HTDQn+2EE7bGpINq83wR23d9A8t0
 6+7hZdlpVLPDFc6IPgjTd6iiuGTQH5FBQGPe7wuuBA9GIIBxnsJsAt+SVnlY0ou+lgTx5W7ztr4
 VZvQYuekq6A+OfOgDJFjqnNZcvbQqUCpRAXkIInVBVfoST5YqRVQN2H8JoaWdDGa0/5sjIZWvoR
 RnMKdBItr6vIm/wEY5Uuvl7cvDrybtTJ0bn3StbOJvFwgDhSbH2jeJXq6p8O7sfQxzl1m3JVx3J
 rws4ZwTA5OXS5YLw==
X-Received: by 2002:a05:600c:56ca:b0:4a1:fb0b:1c9c with SMTP id
 5b1f17b1804b1-4bbf108d33amr52105e9.10.1796406571657; Fri, 04 Dec 2026
 09:49:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-feat-udmabuf-huge-pfnmap-v3-0-144cc7a48f09@linux.dev>
 <20261201-feat-udmabuf-huge-pfnmap-v3-3-144cc7a48f09@linux.dev>
In-Reply-To: <20261201-feat-udmabuf-huge-pfnmap-v3-3-144cc7a48f09@linux.dev>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Fri, 4 Dec 2026 09:49:19 -0800
X-Gm-Features: Aa3M54oC24xvby_64ZhLriKOADafRpMPkrBTO3C0oOodL6DPGGJjjUnl0zp6pgY
Message-ID: <CABdmKX3RoRrL25TLedNf-y6J3kVrSm6ppho1_t0zPSGGzx98hQ@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] selftests/udmabuf: test mapping a huge page backed
 udmabuf
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Shuah Khan <shuah@kernel.org>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Philip Yang <Philip.Yang@amd.com>, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Natalie Vock <nat@pixelcluster.dev>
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 9:16=E2=80=AFAM Qiliang Yuan <qiliang.yuan@linux.dev=
> wrote:
>
> udmabuf maps the ranges of a buffer that are backed by huge pages with
> PMDs, provided the mapping covers whole PMDs at an aligned address.
>
> The existing tests of huge page backed buffers only map a few pages, so
> they never get a PMD mapping or check what is read through one.
>
> Map a udmabuf of 8 huge pages, sized from hpage_pmd_size and the hugetlb
> page size so that it also fits 16 KiB and 64 KiB base pages, and read
> back what was written to the memfd, with a different pattern in each
> huge page: through a mapping of the whole buffer, which must be PMD
> aligned for a 64-bit task when THP support is built in, through a
> mapping at an unaligned offset, from a forked child that inherits the
> mapping of the whole buffer, through a buffer that starts one page into
> the memfd so that only PTEs can map it, and next to a mapped PMD after
> THP was disabled for the mapping with MADV_NOHUGEPAGE.
>
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
