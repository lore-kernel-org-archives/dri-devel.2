Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BC5606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nmzPfoJ6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59F6310E20F;
	Wed,  2 Dec 2026 16:32:07 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 868C510E20F
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 16:32:00 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb5b33e2ffso41965e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 08:32:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229119; cv=none;
 d=google.com; s=arc-20260327;
 b=NwT/NwDEq7wSUZDiQZByJoDScdn4rQV9OzmlnkoT8XireSeBsRMF3Ut61LvC8pRah6
 Hl7eZA4ohkxUqiGhzX1x7tigxvJhqVoJ96z1emn24ZfMGHvG9L7JWEHG6wRukUd/TE0v
 hUr9IfJK/qIQW1bbvHI47kEVTick4Qtfmz7IkOmVHGdop2RCmgFIFYLgn/ZwEO9rYL0Z
 rJ57MVPlrm775+OVqBX8yVmYoxZfwD7UjYIT0AbdE8gp/FDzMfGFLRSCasmlK2HXweyz
 +AhoUiBKaP7muC48m/AStgVK4fzXllim0g234C9CRyf3jybDqlI5ngt9LT80WAvQZixp
 JoUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=r6QLgklH1jg1hV73PN3m4BlF/Fr9rsK7U14CAWiseUw=;
 fh=Ry/3cIMJlRQRGUM4kvMRIh2g0Hf7r/FCP390/Jj4WJo=;
 b=J7t7iHNrAWi9cHrA7s+oR/4y4FmhzdU07F/S/Nk3K8VCf7U73q6bsI8/aXyeTANlaz
 ypI6XMKLrDItwGc9RhT/47MKHg9oJWd8nKDGTPPkbFPvnO45m5H+bctArlz9uK+cXekb
 VkjNBlGGJb9QEcciRUeZQyniokxMLgthL4LPDwH7D62WFoHVlcO4J2mNz/BjK2vNUDt5
 WDky9fhfi61ctR1jnEznJdMO6g4z1IXhOD/zVM1K/K72XJLh+mqUHajF/CM26pfUQtJs
 8IMVmqDO0K/iLKrjwN1c0vxWi3EY2FWMWTAUGzA6HMAlE9l/brof1dcGQoVl5JdkKXJs
 Lz6A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796229119; x=1796833919;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=r6QLgklH1jg1hV73PN3m4BlF/Fr9rsK7U14CAWiseUw=;
 b=nmzPfoJ6bjjCqEfmc/0BvwjQW/TPYHvttpyIg5CAAunWV3dKtcwlv4mldl4rw3yUAO
 dY6y2Zd9HWvloEo+dg+/WJo8gdmglkioa6YnPk9A5H9BGdqR1oSFSviNrzHJCkm6XFIv
 Zt5aZhq0CGaYnst5nl+d2oLpcpqWdvWoiX8UlwMGoK/PFEKCGvXlzvWn2KxOR+mBL+HK
 c5FvD1pgUMikMSzUZXbcZ3MqyaqT3q0+EYJPUkPDpTG3i6GZZdp/d0jQfVLETeyTut16
 lVZpfjn3zpKn29qIsm4zUrREgu8KjKDnwD/PhtU2Of9KuM2oTxGFqia4PPVOvzY6PUtF
 mrXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796229119; x=1796833919;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r6QLgklH1jg1hV73PN3m4BlF/Fr9rsK7U14CAWiseUw=;
 b=L8LmABrMm1EZtxjVj1xr4R8nHCV1zMm18o74/RZnTE0W2O0+XOpHWaE2q2KF2ssoqM
 /zPPZo4Jp07PsLZB5CRCiB6vsrzPmxvBEOO5HaTRNm8O6/pTQ/tjOh7xNA/6sr5fkJh1
 nd5fWOJ1TdYGTjLG3l4+RGGD0nXEV4p3FgDyY2eGG6koBbDG6efZIt4AqllvC97n1EBr
 Qqgmsb2HMfCa6WVSnxGYZQVJgDilHVLZOFJW+vI5P/6XwIv4SGDTMcQDgfy/W+c1p3/H
 YK4HThv4l+RGqyV0ebdaLtZnGYlycbUsG97sXy282tr88lIp3PT4bLbLjwy7P4RSWft7
 Kp+A==
X-Forwarded-Encrypted: i=1;
 AL+hErHwQJg8zOxZ7pjmxybegijgkg5bFhkqSBLaJjdviFqtI+Deke+QRQjdWjgpsohtlkiePpj9aMdjSTE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/jakWl6dUaq7k7i65IEOhKLM1lxpbqM/4sojYWAcT+nAwlvjeE
 V3lUy8jVN2VLLiKKmNqGE4U7z5juSLA2f67eZ1iuhi4TTrb+9MqWMevutaQwE93kaz8+l9L6u9j
 f8431o6BSqg1q8fizoEK3H6N9te88ooEurjUzkGY7
X-Gm-Gg: AZFdTZcGH5OaRs6J6VbV0TTcErku1q+dDT+zIIpUaqrCoENQKkYG5Nl2db5bCjs3SHF
 gHS8uRHMFCBU+IwnoNqW4GDwfcaWVUMRwxKJ/guw8WSkiI1Ordpfhzp0vXodR6bP9Apov+ZU+6J
 D5zX7W6YYCHqxFJcxtNQsvtE9bB+XqYDkRx+mqsdGTKV5tHL11vvtK0/dRlZ4AZkwm9g3PvgdRr
 ejZWsF8XKPzLRi4Td4NUqZK25PQ7e1nx7X46Zj/xp4/gRcaZDJETj4Xszi1nIiyNUHFafxgdNJR
 5QnU/m7wGqfwTmDRjblh+5gE4xul0RUPRmNyg9x0rhWVQwqlfW7DjaWYi/TScNOZICdNiQ+/bwN
 qbSgh3BO4RK6Bt1JTGkpgJajSH2gXhGY+9A==
X-Received: by 2002:a05:600d:864d:20b0:4a1:e7fc:fed3 with SMTP id
 5b1f17b1804b1-4bbd7a9d021mr761265e9.13.1796229118455; Wed, 02 Dec 2026
 08:31:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-tyr-fw-parser-v1-0-8aab2a711f9b@collabora.com>
 <3A70BA02-A671-44DB-B5D3-0D67C88A7785@collabora.com>
In-Reply-To: <3A70BA02-A671-44DB-B5D3-0D67C88A7785@collabora.com>
From: Sami Tolvanen <samitolvanen@google.com>
Date: Wed, 2 Dec 2026 08:31:20 -0800
X-Gm-Features: Aa3M54p5JQ6_4w-xuBA7FgBmIhINuRHRTDbmeA9FVlMal3gQV6OJUkDV9uau_mM
Message-ID: <CABCJKucuV=eqW5ueqpGRNsUaoBnrfx01rWp-+BOP5Ua9uLtUJA@mail.gmail.com>
Subject: Re: [PATCH RESEND 0/3] drm/tyr: KUnit tests and fixes for the
 firmware parser
To: Daniel Almeida <daniel.almeida@collabora.com>
Cc: dakr@kernel.org, simona@ffwll.ch, airlied@gmail.com, aliceryhl@google.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 11:40=E2=80=AFAM Daniel Almeida
<daniel.almeida@collabora.com> wrote:
>
> Sami,
>
> Can I add your co-developed-by + sob for patches 2-3?
> They are basically your fixes + tests

Sure, feel free to add the tags.

Sami
