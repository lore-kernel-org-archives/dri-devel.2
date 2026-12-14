Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFAE606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nhSwgeoe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1ECF610ECB2;
	Mon, 14 Dec 2026 23:19:30 +0000 (UTC)
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com
 [209.85.208.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79D1210ECB2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:19:24 +0000 (UTC)
Received: by mail-ed1-f49.google.com with SMTP id
 4fb4d7f45d1cf-6c413d329b5so69694a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797290362; x=1797895162;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8W+yF4pT1Uv5ytxy91c7WYAxTvKMZZedDodODUrhXI0=;
 b=nhSwgeoe16igYBUoVIGo+Q4LIFMTyKLWoM7Is4Vm8tJ2AO61SEFR7aB2IiHMSH6PLK
 W2mXoZoJ4IvdfxzltVtWNtYJIUOZ7AoP7LlxmQHqwgfu8YozgQUUh8NUeO9S8TqwWQWi
 kLo6AlQ7dHT14pYlfCrxnM4USfAUh9+tjGKZ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797290362; x=1797895162;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8W+yF4pT1Uv5ytxy91c7WYAxTvKMZZedDodODUrhXI0=;
 b=qMXwx9Bd/28dTfuKicbBMSFOsqJmzAeIlv/SFuBY0YRKifrpzos88Zl4TgV7u/6qqR
 ZgqXI25AS+Ulqem8b5N0BShF+fBjsgZ0YtnM9W2Be9qKldYPj+hgwrFOo4nV/6tILTJd
 clyTVhNCq9Di6sLmgUFvRp7v4oZRobf8f6FB32puAYBAZfgccnWCrqE+wPo7jamKX2kS
 D9nnLFAuluvav+vEJEuyJquO8Rcy+gvqxS92dlVNXTr5qyzNCcyUpIBTynbqbvCRUyWk
 /MOfbdw3iCCxEOR12Gkn49FeWGo1Tn28Z91pH4veUczGqu+Ui15GcH8QJVrMAHLqcTyw
 O93w==
X-Forwarded-Encrypted: i=1;
 AL+hErE329hE5DzDv//gOpqLtj7xsCBv8Voj3qnrwkTtJHtg7gN+WLipT1/pYIjWRV5/KmeCpvSpecbawyM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGMMsDl+Rqr1jUl8gomn7Kk9/RjvE12Na8VGVkKPQOBaxwRXgPH
 L52txgB0RIQDnXoFRwIpHwV3jf5ZyRSjidenXjaf2aSsAjJMqJFnbZ87PCS+fKbrMtv/K2Bd22U
 ImB5Dkh38
X-Gm-Gg: AZFdTZdAOJA7NEHs24vbs5R1Gf75Qe2evBIqTu5Qk+fbx8Ba22QyiNGkw4XaUdr2yxb
 uy5HNDSySZFX0lRJjCXQIQN50es0n+mPCaTfEy1+OMJvjlcs8e0LjQFfHvtVEXYX3EDYqxF7VEh
 Rsy9YEeI0bHhWnl1OPPnghumYxYlFDYlcJYWrOA/dZM1+LVEHfR9h/OpUiVAd5AbpbE1eJfx0th
 AsKcpJ8Ow4zmBm47BhTcoJ7kGRoqV1VpR1UBn9iKYJDDidhE09SefZrh3S4wSS5JUO4KpJlcwz1
 WAqZEid7gBP61eCE7IcyQ1e20SgRM8XfiZELXfwXFhukn2+2ZfKj5dqHKARZz8Q5bYzD0CXItuk
 JhUz6CqKR2SNA5gMMpeVwxF6aXSCuj1izB49Y80pz59WHVbgsxBDZzSofV0H5bBJb3V9Tp5S0t3
 eDy427U1CggN42MbFdF/pp49gpUla7jCaiL6HuLzKEPndS18LLtT4VURm7r+eBJXr8koibIV93o
 xyoO7zsyqXwt2e9UXTcDHYSNX+lkOhXLCmXO/kKHfdlgsuyN7S+be5OVknQEF4wV6tvreF2pL9f
 p2b7uuWW0G+Peih2ISsEvUr9B+NNRyYzSpkttxs4103D2DPuRLF+6U9AW/j+EmKr4+8YA4yywbv
 OMIGzlYxdiCnK6b0/jJKMqeSUu2FamCXWnmo=
X-Received: by 2002:a05:6402:c54b:b0:6c5:530c:9c28 with SMTP id
 4fb4d7f45d1cf-6c7fa0b2ffcmr51586a12.20.1797290362269; 
 Mon, 14 Dec 2026 15:19:22 -0800 (PST)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com.
 [209.85.221.53]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8060f8c41sm39078a12.27.2026.12.14.15.19.19
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 15:19:20 -0800 (PST)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso57373f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:19:19 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErEoQnKVQQAUxdrJaBio8nueEqCcvLbgFFrAVbC1iAMEk4C+glSGIs7zKUbIICoB3rx3/7mTHInInMU=@lists.freedesktop.org
X-Received: by 2002:a05:6000:240b:b0:4a6:bc53:246c with SMTP id
 ffacd0b85a97d-4e9257de8b7mr305665f8f.42.1797290358786; Mon, 14 Dec 2026
 15:19:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru>
In-Reply-To: <20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 15:19:07 -0800
X-Gmail-Original-Message-ID: <CAD=FV=XBWkK3zJ5_Mv5WFy5tBf_wcLKzqDDXTGxcwxy1v1qtDA@mail.gmail.com>
X-Gm-Features: Aa3M54r47uXMGO-lUjKf2nv3LoLh4d6iuRJ8-U4QXSq2EdbkbmX51Ik1fQb2I8I
Message-ID: <CAD=FV=XBWkK3zJ5_Mv5WFy5tBf_wcLKzqDDXTGxcwxy1v1qtDA@mail.gmail.com>
Subject: Re: [PATCH] drm/panel: novatek-nt36672a: Make use of
 prepare_prev_first
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <quic_abhinavk@quicinc.com>,
 dri-devel@lists.freedesktop.org, phone-devel@vger.kernel.org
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sun, Dec 13, 2026 at 2:35=E2=80=AFPM Alexey Minnekhanov <alexeymin@minle=
xx.ru> wrote:
>
> The DSI link must be powered up to let panel driver to talk to the panel
> during prepare() callback execution. Set the prepare_prev_first flag to
> guarantee this. Errors without this patch look like:
>
>  sending dcs data ff 22 failed: -22
>
> Fixes: 9e15123eca79 ("drm/msm/dsi: Stop unconditionally powering up DSI h=
osts at modeset")
> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
> ---
> Somehow this patch was forgotten during the last panel-nt36672a
> rework. But during recent testing on top of linux-next errors
> were reported, and we've found that this patch necessary to avoid
> DSI transfer errors during panel probe / power on.
>
> With it everything works: several screen off/on cycles went
> through with no DSI errors.
> ---
>  drivers/gpu/drm/panel/panel-novatek-nt36672a.c | 2 ++
>  1 file changed, 2 insertions(+)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Pushed to drm-misc-next. I put it there rather than -fixes since:
* Putting it on -fixes would have caused a merge conflict.
* The issue has been there for quite a while anyway, so presumably
landing in -next is fine.

[1/1] drm/panel: novatek-nt36672a: Make use of prepare_prev_first
      commit: 23a2cb3f31a6ce404d389cece9c48111793e67c3
