Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F98E606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CPbVD6I3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7861B10E8F7;
	Tue, 15 Dec 2026 16:49:18 +0000 (UTC)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com
 [209.85.208.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F65D10E8F7
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 16:49:12 +0000 (UTC)
Received: by mail-ed1-f42.google.com with SMTP id
 4fb4d7f45d1cf-6baa6f27904so1185321a12.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797353350; x=1797958150;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bSv0vw4p9IDKHjv05ul9VsO2OElvKXZfAda6AaX29X0=;
 b=CPbVD6I3kb+141TMkCqQdPz6E209p48k8psHr5t86+Swa8hUwpw4ztAnirzHC36xjt
 UmqxC+dQvyFO8219Zo6SdkOAOBcqo/ThK5uYgAVbvE3d+v8Wzuwd657fGmBXDwbvTWSO
 bNqTiugEke3FwbkFBwVmYi/PPMdcfuzxgQMT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797353350; x=1797958150;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bSv0vw4p9IDKHjv05ul9VsO2OElvKXZfAda6AaX29X0=;
 b=IN4mdhkFQjGNlE5FJhxR2J+iKgJiyEYTm6uUTiiwUWlYs2HQmJkfu8SxVFF0nhb4Mq
 gA+ICUYLRPzkEN4lyJiZdm6kOk/SnhP2B7OvpFOL/q/as7q5XTBuCu3es8Fw/bOwVx24
 zG3iTAT358I8gLz5cwApWNjzzapfo+BJy/MgEY1Qw6ujGTeRqMFz/RUUTxjaJN2YQAdY
 /YPA0oqFpr3fU+Bjdid0sJHuK1VVVDl+6TDhh7dDQADc/JiUAsaspxBGhDREyZBHYVCt
 cy8Omzt0KPL76cP2xO2lZdXYeGzkSrTRK1fqYUdWxZFXgvbmT0T7Sh+duy3WE8ifFjKG
 oldQ==
X-Gm-Message-State: AB4q+uHcKegyeOh1rrjop6qaUg8dQx9NbJN2rCf8XQqQ3jAdrBjiQTCE
 dMk+XBVJ/hiWqYz7XbyzTwvYnJRPC2sPMtmoas+5ctnnkQ7Ket2SE84V9sqfCFVryXCotBrrCaN
 Kx0Y6frmm
X-Gm-Gg: AZFdTZdDlI9PvuP/oLyRREhPRAifmg9MH9NFXfAPvFt+IOaQCjah2klJw+hlCUaweoS
 OCkWVScRfQSTXrwb7Vv9KOh6CjbLJlLqwTc5OkRsMjFiboaazT/FNivyObMkYV5Oy8AeNVoEvzh
 jVOqlKuVpICdcHunXK20Wa0XEB6hr/0NprhKULmrdo3NPXsO3FlZanyUAeRRHdwSSzKWVcIOo9l
 uOs0IJJIIXvBGaNXfGK1buSe5CT6yaOy+YYrrae/fQH6o0nOnD8JME0jVfnS5Y/yLTSAg8z+LSI
 tyv3xCiopZaSdxfRU7p4xKgwXGhUn+qRo8rYAj0In4ZgfNUsi/laPQdFxLLhAmRq2xrAzxBFCkY
 NdTGGq2I7MCBKqsWWMkO+C0GdJ3IL9vWviov9z8WnbfFmKCG/EENQsmXw6OP3ERmZBBxDsEcP2Q
 3m9jw8Az17qmSso1LculsqeBBKnx5OwTI3kNo3A1yrCJw53ORCReXIjhnDCkNAcB8A8uHgY+jS0
 h9XwHMc7DbjKPMIYnLTK9gcugtSp10y8aZtYa2pJX+plaa8UjLfAT/nyExUFE725i7JT+YIZzbv
 1QN6592UhKorrC2y+HLzbVbbm+ZsiK/aMCot0MZ4mu+DEA1VLVor6+1rsNwkP/qbVuI52cvzk57
 739YiimiYcNpuIQ==
X-Received: by 2002:aa7:df11:0:b0:6c4:a908:5c9 with SMTP id
 4fb4d7f45d1cf-6c933bd6f22mr15235a12.44.1797353349790; 
 Tue, 15 Dec 2026 08:49:09 -0800 (PST)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com.
 [209.85.128.49]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c803625f9fsm938669a12.5.2026.12.15.08.49.07
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 08:49:08 -0800 (PST)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so8623735e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:49:07 -0800 (PST)
X-Received: by 2002:a05:600c:3f0b:b0:4bd:8aea:160d with SMTP id
 5b1f17b1804b1-4bd8aea1633mr56184345e9.4.1797353346910; Tue, 15 Dec 2026
 08:49:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <sashiko-outbox-267975@kernel.org>
 <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
 <ayCmkRXcF4jux2Xw@YUANJIEY2.ap.qualcomm.com>
In-Reply-To: <ayCmkRXcF4jux2Xw@YUANJIEY2.ap.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 15 Dec 2026 08:48:55 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VsGiGivASmrRVgy+8cPEZ3wHMEY1DG6rafjZQ7SVD6=w@mail.gmail.com>
X-Gm-Features: Aa3M54rePuDUFnveRRTQXiQ7wybvqvfrHqFB6dsyuU89CzT06m7tLDCBOZUtDq4
Message-ID: <CAD=FV=VsGiGivASmrRVgy+8cPEZ3wHMEY1DG6rafjZQ7SVD6=w@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
To: yuanjiey <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 linux-arm-msm <linux-arm-msm@vger.kernel.org>,
 LKML <linux-kernel@vger.kernel.org>, tingwei.zhang@oss.qualcomm.com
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, Dec 14, 2026 at 6:31=E2=80=AFPM yuanjiey <yuanjie.yang@oss.qualcomm=
.com> wrote:
>
> Sashiko is right, and I'll drop this patch in v2.
>
> I went back and checked the board schematics:
>
> On this SoM, panel VDD and backlight enable are driven by SoC GPIOs,
> not by the CH7513, so the panel-edp delays directly sequence the
> LVDS panel.
>
> The "CHR 0x408c" ID is not really tied to the chip. It is the EDID
> from Chrontel's default Boot ROM image ("CH7513A000"), so it says
> nothing about which panel is behind the bridge.
>
> So v2 will just be the DT patch, using the default conservative
> timings.

FWIW, this might be OK for a short term solution, but it means you'll
always be booting with a WARN_ON and with very conservative timings.
It sounded as if Sashiko was suggesting that you actually model the
bridge chip as a driver. I haven't looked at doing this, but maybe
it's right?

BTW: I sorta have to believe that the bridge chip has some type of
storage on it that holds the EDID. If it didn't have this, how could
the display resolution / display size / refresh rate / etc be correct?
If the EDID can be programmed, it seems like you could actually put a
proper panel ID here? Of course, then it would come down to how those
panel IDs are allocated...

-Doug
