Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD21606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 03:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MVvfnWCR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A8EC10E78C;
	Wed,  2 Dec 2026 03:34:20 +0000 (UTC)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com
 [209.85.208.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8559B10E414
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 03:34:13 +0000 (UTC)
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fd5so12407580a12.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 19:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796182452; x=1796787252;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=W/WRuBWaVXrqUiaavGCC4/sn3QZK/zFkIxmpKfaYBYg=;
 b=MVvfnWCR3ib/exM/xo9HdWeJ8Mkjc8gytfmoWDkOiRweFDrRMWfd5ZfK13LSxoXRt/
 6IN0J2OmWmlTV+szW2QRMmbRVvneozzjUaIJCLz1ahG0rp8qXybhLRNjXHGqHQlNImY3
 dQMN8Pvp+D9PQLLSfwgY+Tey/czGRqII8IUqA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796182452; x=1796787252;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=W/WRuBWaVXrqUiaavGCC4/sn3QZK/zFkIxmpKfaYBYg=;
 b=tJu9vXfeFAa4DTMzFYXTqL7IvM1zxZYRqB2o8zeDW7lgmLstZnSVzgHbFAVKJFvGDa
 NQIbt6U0/KyV/jkVncQK/rkGwG0M74sVSWYLqvqH1qkPjwJUBr1w8BWG2mSntEAvFebo
 2eIgFy7jD2zxjT+Qe9P7GV26Pkt40OPJEs2zxzAnJLWXhOkPG8d5tjlDfZX/ZiHov+c8
 lS7q27Y18+gDTorDNqkdbQyV5O6sBy65PNbMFGfZDHZV6QG5YSqyotm5O5CXeOrWiegQ
 ww5H8buSM/KONwwL+zQR+9h8NeK2g8z9A3knnD5xMH7XediovgVXReaR8iCDx5BhNELm
 Vy0g==
X-Forwarded-Encrypted: i=1;
 AL+hErH37DRRE9ybPmy8Yaf5eyThZUsAK+zD+ePU35u96Af4DBAkUy38UCrWLQOtFbdk2VTio3bUDg5SXU0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z//AfxDXyzIeW6ruICWD0aAIjQEiU0iSaKIEvyb2O9wEndcTrii
 K1aT8d+jhRuAYKUzSENyeg5qgH04XIZTM19vMkVpeUdIpXtJ7buJM7sj5LlzvJ3oBg8fhVq/vgr
 9l1kGsRfI
X-Gm-Gg: AZFdTZeD5v5af5QBLMCOeofpwuOgX2ffPWx3wPnVyD4gLsonr5HG8ULcF/aQ+I5gb9t
 UkMGsnWpyZfVVQUuf9ewDvVgKhVZZz0F70SW7WY/ES/zGH2NSUxHIZDzC9KC4bPJHuTixvyXe6Q
 /0jWb+2XybIH/BZPuuJccADEY2r/tHRpJnbuke5GJxsIUcHTJL87OeYvToevwPnlt8of82qNQLl
 7q2SJWby5rSRQCNGNCIs7UOdg6mSZ8+uto44xzuqYRqOP12wIk/Y9L5PWQ1ylU/jSRGEE3AZJtu
 C3exgeDO6fskvdIlo/LnKaikp029Z8+xyaglmmNh5tNkjmoMDrLzBzS+HngvnzJV6NFn0ANchdX
 45Km51cO2MBzemHNj+fgLwwmKap/aD5wQC7Wqv3Ooo6tHHL244l6V+swtefeZfyIpCWDdG9nlFQ
 8qhZE+dfWD9BfcjkkqUKq4qS4Kkq/3QhEk7Ew09smyEc+qOTNx3am/cTovBQ/CzGtzgsdCD3vjc
 ykRDKfg+8JRcpbbByEre2dGO4EQHmaE2NPw4IZu0/0jqbjUYj/ty2VYeCRGcaKAtbvfAnjg6fHo
 AwLD9C7LjemZBf6VSoYmJj9Lx61Yk/aTnU/RIRZWw7SwrkaIsM0Y9pS26qtudl+7Qfw=
X-Received: by 2002:a05:6402:5486:b0:6bb:33c1:ccee with SMTP id
 4fb4d7f45d1cf-6bb33c1cfbemr16358660a12.14.1796182451872; 
 Tue, 01 Dec 2026 19:34:11 -0800 (PST)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com.
 [209.85.128.52]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba6f8fa5b9sm14609657a12.37.2026.12.01.19.34.09
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 19:34:10 -0800 (PST)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so108220285e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 19:34:09 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErF53jTrrPWOzHrgEx+3qYtMHKJr/D0Xli8mVrSMppWaKlKS8QVzZnoLocomj6Jm/I4ljLlA3+UD4Dw=@lists.freedesktop.org
X-Received: by 2002:a05:600c:83c3:b0:4a1:7e77:c382 with SMTP id
 5b1f17b1804b1-4bb8880ad68mr765990825e9.5.1796182448783; Tue, 01 Dec 2026
 19:34:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-visionox-rm69299-enable-v2-0-d4aca6d50b05@ixit.cz>
 <20261126-visionox-rm69299-enable-v2-2-d4aca6d50b05@ixit.cz>
In-Reply-To: <20261126-visionox-rm69299-enable-v2-2-d4aca6d50b05@ixit.cz>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 1 Dec 2026 19:33:57 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WRaB4qLfNa08jNyBfPgX0dWRNCeiDLyvaXgbH=ryjq=g@mail.gmail.com>
X-Gm-Features: Aa3M54r1U1GTKBxsYMZCy7c1AtZH0nJ29w9dHBSa5uHKeiG03408PWrFXyRWiME
Message-ID: <CAD=FV=WRaB4qLfNa08jNyBfPgX0dWRNCeiDLyvaXgbH=ryjq=g@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/panel: visionox-rm69299: Move power_off() into
 unprepare()
To: david@ixit.cz
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Nov 26, 2026 at 11:57=E2=80=AFAM David Heidelberg via B4 Relay
<devnull+david.ixit.cz@kernel.org> wrote:
>
> From: Guido G=C3=BCnther <agx@sigxcpu.org>
>
> No need to have a separate visionox_rm69299_power_off() helper now that
> visionox_rm69299_unprepare() only handles powering off the panel.
>
> Signed-off-by: Guido G=C3=BCnther <agx@sigxcpu.org>
> [David: only fold power_off() into unprepare(), keeping power_on() in pre=
pare()]
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/gpu/drm/panel/panel-visionox-rm69299.c | 13 ++++---------
>  1 file changed, 4 insertions(+), 9 deletions(-)

Seems OK to me.

Reviewed-by: Douglas Anderson <dianders@chromium.org>
