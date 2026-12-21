Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05761606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=6Bp/7fwY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7419310E77A;
	Mon, 21 Dec 2026 11:33:36 +0000 (UTC)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com
 [209.85.218.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CEE3010E77A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:33:30 +0000 (UTC)
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c55995a9ca3so551493166b.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:33:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797852809; cv=none;
 d=google.com; s=arc-20260327;
 b=Ni5+G1DMSS8hcgGFFqP+6BsCppYZLBD+p6nmykqjbhbXuspHTJxXM8V8NkVcrWvLML
 7v3FSnFAcrE4vWkt9xtt6cTk0avMcOISTqqPD9enTJkomZ6zY4QJuJ7KoRm4vbh9LiGJ
 Tj4zFmBHDF7FUTdMBJRN74VQyT6FrPCxFY+QJTHPmbkk/yihfQMcYQyj5bs6qa0C+tPj
 2csEN3Mz0IwRv9BF5zKdZV5eV0NC678KwWqWFtK9c8Kc2fyqW5TZAbY5N1pyOh4U3Sjl
 p79rYSwQPhPzIzJKmOz7m9eYfAks2BM+UkeMl6tFpd/xKvJSOdaYZhHiMZP5xPfS7txU
 z+1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=vq5sWSMQ8tohFnVtPRR292MjMth3BcnDbDN+bh62VcY=;
 fh=q+lAnyMLFlesM+r4Nm6e+FJHPrrclF7hljeXIMHpoRA=;
 b=ovyRDDdI4SUYa54yiR2M/AfNfqNjtR0DM7X2g+gNYJ3IEHWlzmHX2KpbACP1KQK20m
 FcxzqPxri/LwEj9NMiWGjD84tqklRFA03UdB/a6gX6VBAA/t38kGi/UVqzNYUV8cB2yx
 1VInuP6qQzPhWqi+v/6q3oW21vkpHqT420Ab4Slac8CFsVwy2Vh0tHVa4GD0N5g/+YaX
 64pIFWbnMaJR3Bfda4MLWjtIod9KQYA8KCNnw4h44IJhYuOvy1Lyol8i5QM0G5J9PLKg
 oKQHNFdgbR7fOckalWYHO6kuzNzbEKhfN6wjM7xi+kw4GPcktOijsw6pHwHlRp9VyCp8
 5Pew==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797852809; x=1798457609; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vq5sWSMQ8tohFnVtPRR292MjMth3BcnDbDN+bh62VcY=;
 b=6Bp/7fwYkXGxXtjy14OuM9FpD1QOtbBlgyLl21l1VwcjSvvWZnrXIWOR8Sjymx6gWt
 dE894kJBRBAtNyc5flz9216skyxCLrmt2Y5H5v9jRL1zA/JfnPxZcjPrXdm52l+thNqz
 Xoiubzr3jlgpelU2+GZAVQEE0lfCeqFMu8brwJlS/1H8XfpcpBV/XGCwTcawgDLA32XX
 c9c1e1DRHm3QN78MbC2yVy+avsFrtFbncIy3RvBqryY9wDr0aG+9b2MSZyyCtETuo1rp
 BEmNau9Dwl4999yjgZMXH5I11sUHKYXQpAvSRwSKLnr7lXqn9dHvTkBHCok5Z4OmDECJ
 WXTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797852809; x=1798457609;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vq5sWSMQ8tohFnVtPRR292MjMth3BcnDbDN+bh62VcY=;
 b=A14Cauylqhkpb2iqaq5uZYCSZO4vXgyTxFNySGy+YB0daymgl338eRDPabnx7dLsyZ
 npRY9tJ3CKgV3IkOhDGMQe4GZ6PA1AYBS1ZU+4gLJ0C5+U52KOycd6FSu3/vy8EMtarV
 XYs6n6O0Ao/MSkdcsGg+/ocYdeCr8IzutTRwGvsXqStStRoPVyrh+UAKvFP7DJMhrBcO
 eqjQ8aCb/PG+URLFredbLz8nH4yQe4ZLzzx2+u4YmFSBO5nY6ksrpyBtFbhTk6qK8VaX
 Bn455o+YVGRzrupbsr5pBIhldQkfDclvvQCn3iXFsHbKpRDvHOZLuCT5StPpJl4rnVcm
 TcLg==
X-Gm-Message-State: AB4q+uHy48HOCYwQhcwuluh7ETcgy3uaTJGycL0mMVLnCuHJjhs+fgys
 XXeYezGFowAZvRP98xDPPMMuKMeTHVBLw1lb/6Nn8uih5tejbiSHkrCp4dT7+pmRv7/eiESVxO4
 TAoOaMFsK23urOi2ZIXly+ADtsr87YYypdnmyF7kVjQ==
X-Gm-Gg: AZFdTZfJvrZJa21G3trfRosMPuZBxt3ylH9/cHlFRSIvV/taMy12ToEPtfQ2/Cn69eh
 +74m3bwmnolQG/SbqIEXdbxryF5bRPahmbo6wpRe7CpSQUTzveIOdWEjw0Mbb/eF1YR/7BxhwAp
 j/jk9qP90RoQ591xeh/wGGdykqvCY/3os6eMlLEEFZ1rzu44BJ0H699DskhgyJSDmJK2qdDIZLU
 NQhOQvVdxZLajn2G8v3WxHoHMRIpv67VIMJcLxqH7iQxY8/isQ8npgtcuBrsxhuKe+AB+uRskDY
 lSsXfw1GfWj/LUFR6MjF2Qb4b7jbiSTjw8Ratkv5VUxf/mOydWorlFaOqDcggKHGoXypW+6FQwF
 Qck8IF3uIDEE5l8TMRF7wfGZnvQVs71xiXY17k0yAtGKCiNpn2UjJ6XDLqG6CReaZ3qkcxUVYyE
 9QgF1kIjsxK1oC
X-Received: by 2002:a17:907:9485:b0:c55:92bb:2368 with SMTP id
 a640c23a62f3a-c599c1ff453mr397748166b.1.1797852809182; Mon, 21 Dec 2026
 03:33:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
 <20261221-hdmi-scdc-max-rate-v1-1-d0c2a13cb690@flipper.net>
 <sashiko-outbox-281515@kernel.org>
In-Reply-To: <sashiko-outbox-281515@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 15:33:21 +0400
X-Gm-Features: Aa3M54qJaw-MBP4mLj3VC3NGhPjA5RbUjz7NpT-ll6STLY9whBVzt95yofBZBX8
Message-ID: <CAKTNdwE7upF=wKsB=MNyytssn49TY9YrLY5gUrjK8BWZrG-3qQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/display: hdmi-state-helper: Reject scrambled
 rates without sink SCDC
To: sashiko-reviews@lists.linux.dev, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 3:03=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/display: hdmi_clock_valid() omits info->is_hdmi in
>   scrambling check
> --
>
> commit e3b4dc1f771dfc3b8cd360e5f6654a71fdab80ec
> Author: Alexey Charkov <alchark@flipper.net>
>
> drm/display: hdmi-state-helper: Reject scrambled rates without sink SCDC
>
> This commit rejects TMDS character rates above 340 MHz in hdmi_clock_vali=
d()
> when the sink does not advertise SCDC scrambling support.
>
> Link: https://lore.kernel.org/all/20260901193938.547E11F000E9@smtp.kernel=
.org/
>
> > diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/=
gpu/drm/display/drm_hdmi_state_helper.c
> > index 7cdb7ca3dc12f..0d56701611da4 100644
> > --- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> > +++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> > @@ -566,6 +566,11 @@ hdmi_clock_valid(const struct drm_connector *conne=
ctor,
> >           clock > connector->hdmi.max_tmds_char_rate)
> >               return MODE_CLOCK_HIGH;
> >
> > +     /* Rates above 340MHz need scrambling, which is set up through SC=
DC */
> > +     if (clock > HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ &&
> > +         !info->hdmi.scdc.scrambling.supported)
> > +             return MODE_CLOCK_HIGH;
>
> [Severity: Low]
> Should this check also require info->is_hdmi (and info->hdmi.scdc.support=
ed)
> to match drm_scdc_sink_supports_scrambling()?
>
> drm_parse_cea_ext() parses HF-VSDB/HF-SCDB via drm_parse_hdmi_forum_scds(=
)
> independently of the HDMI 1.4 VSDB, so a malformed EDID with HF-VSDB/HF-S=
CDB
> and SCDC_Present but no H14b-VSDB leaves info->is_hdmi false while settin=
g
> info->hdmi.scdc.scrambling.supported.
>
> In that case a >340 MHz 8 bpc RGB mode passes hdmi_clock_valid(), and
> drm_connector_hdmi_enable_scrambling() then fails with -EINVAL at enable =
time
> because drm_scdc_sink_supports_scrambling() requires info->is_hdmi, leavi=
ng
> the link unscrambled.

I don't think this one is real. I've tried overriding the EDID on my
4k@120Hz monitor (dropping the HDMI 1.4 VSDB), and it detected the
clock and locked all three channels with all error counters at 0 using
a 3840x2160@60 mode in a now "DVI" mode. No errors, contrary to what
Sashiko fears. None of this is spec compliant, of course.

I can add `!info->is_hdmi ||` to the check for v2 out of abundance of
caution (it's cheap). `info->hdmi.scdc.supported` check is not needed,
because `info->hdmi.scdc.scrambling.supported` can only be set when
`info->hdmi.scdc.supported` is set anyways.

> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-hdmi-scd=
c-max-rate-v1-0-d0c2a13cb690@flipper.net?part=3D1

Best regards,
Alexey
