Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9CC606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmpiM/Sq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E68310E186;
	Mon, 14 Dec 2026 21:54:26 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A518C10E2AC
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 21:54:20 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-38a2a394335so12759eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:54:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285260; cv=none;
 d=google.com; s=arc-20260327;
 b=gI4usaGKYK6yHdO5Zv1keJtvrnNORd2Luo0hF0w5CZnlC/D13fMYLMGRCb5I2BkkQY
 3xW5q3yoZpjIA41JWlhzk2ZUCzZjkG7dCveB3pTMStobaynNkkuFjTAFB4ZXCt5s58TD
 eLEZb/iLAIGEW1yd1W2Dv/sb7DLBD/1MvDaFcBvA6akAGpS9rXjnpdXvbIcBwZeItYK+
 COnfqRr99wnbjqfBzPHmDvSM5TCKgCWhnt8S34Fgy0kIDKmgP6Sb4/6tUWN6kIAC0Avj
 PWH9sYXJ8GpZMnLf8OgskFH6AriywKpCCgSHasjgnvf7AefaKsLEIZg2Btdq2FpObFZE
 dXIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=pk2ZfL97+gIfhs716ZGTunMyfp0d3M/NPp5kk1ew0A8=;
 fh=28WWmd1fL5rGjca9cQAmECSSe5ATU1QQI0tGaTviNqQ=;
 b=ARrM7cN3EcgfFq0yHNMkLcMlT7oYQ67DymI1tJQxXRGo3eplPgwmnvBszBWb86LRGk
 P/TfTnzyB5g63ki0FhIQzcxYPjvJIrrooSCIydXhnuHbQb3UPf5JdWUvlwqWGV2jLPo5
 qXeowLDjbbcKr1GgUsqmRCCtcpwsE0qvOFYfBw0DsfrEfmsZSVja1fK7NFecwqgIaCNT
 sWIOhQQCvLzE+192zLhsRuRjiKuifUtzc/b34QIW702LyM+cg4WPwBVNbMVVNbNR/kC5
 wYoU2fdUCtLjnMhmcwisSr1hYxu4bDH0DujWkVeATBW1YCn7+eAipsB/bxiL/v9Jq4TY
 52vA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797285260; x=1797890060; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pk2ZfL97+gIfhs716ZGTunMyfp0d3M/NPp5kk1ew0A8=;
 b=nmpiM/SqU9piBOplhV/U1twwWbAuBpasVzRd7WgJU5HgZb2sS4NmAEEHlJNeqTCzQH
 qjiu8cjpMBdmSKKqOavcS7BSgrTJFDT6LMB+PhnmX8VxP5ZvddGD+copkFvUFp9Fy+oH
 rrDgcqnT8fLpZoWKwedKlSUAHVIGUAKUDHSRykT/XXC9aY1LJaC1qQPpq79A9vpP0cJF
 fOWhhhXt4hyyi8LPZ8rkCFUii7fZ5V3+xnH5J1FoaV0lVI/bl82uQRLApr/lvKXo0Ahc
 uYTaMQOOZKfxt3AavBYdGKpRuPK64TYtCregTu0v0SugE5RkYiKk7IgYIkbPY2wPmlPb
 FL8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797285260; x=1797890060;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pk2ZfL97+gIfhs716ZGTunMyfp0d3M/NPp5kk1ew0A8=;
 b=qHmXUEZT04A0eHpsR8HdEKSk2gzIuxrwCDX/IawCACRlQMtbsbsqIt4Chpy/IWxf+B
 MC43K7lsTrYUw1cDN3MFjQpdpLayGJzFbPFFCX3zNtd6IZ0uFSwVT3HucS+xrzikafdr
 mzztwpm3p6nQMNNAaLYjUQs5FikbZ999V+8PklCPz8BW6sYmOnSYdSx9QVcsJaQXErXq
 VUGDRxaflwvCGcLCPmmrXynT8nZHpmmCDkVGwg3vZ6267L9MUwlYAWCQ8AJDbdPoJBZk
 J3XDUNhHJfBMjH92yTIAGD4B56NGrVdkqP3rOlTG78snIihXTR6mdCDj3XNRpeQAstOz
 LUBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGZ0UbVFMVRfOsJlo6rgI6V+1gOC3HzHtXxL2Cz3o62aap+ol9NqZc01LXXORhuWiWuokK6Ed26n9c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG/pNSHcHROY9Wfh0CHjrnG1tNegrlXb8a8WlAin/bdp4tdwKDD
 5nvq64x4megXVMESzjENVgpmYSr7STSo5Y5APnzpB13cTX5YFhleimPkrhvU51oxjr+TdsD/ZJf
 eyLyZXlqqCPzicZ4sNki+h4UIi0FygtQ=
X-Gm-Gg: AZFdTZe+T9mkjyHeEWCLQQLNfgvwjEuwbqJYfXeUYllI+SkoWK+XRkYvjL3tYPCy+ym
 yexLCU26L5lPvzUu7WWJyCxlu/g+Yh+edKqrClhNLDlyqfQw+dKc+HRrQWmhicOVRzSzxog8/m2
 C5zyt0vSRhjx5Y9PFOpwTnSHz8IPqcKyOvcDeTCcfybLfPjfvjtBoTXiXJKOFUsM2BlK/j8HMRY
 pscYQ2ucWOR8FVATmTNoEUEbJY7cykN6MK0s4vLxlW2oEUgVvdUgLxBaDPQL2jiUIxNBu4Uw7xq
 yaSbiuxJ+T1SrHHCiXnv9Q8h8TxrDiYFs/Uc0bxrC+NnrMBBem18pYZulmktSeRvPO19i5ibsZD
 qhHzbwfbOOHdDr0QYsVJ2fnYx5UgKWwRZApJUPfwUyS4390Hb0OM4Hzuk8oaKmiLIELPQ2w==
X-Received: by 2002:a05:7301:578f:b0:387:4ed9:405f with SMTP id
 5a478bee46e88-389fc961ba1mr8461253eec.24.1797285259647; Mon, 14 Dec 2026
 13:54:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206004740.25246-1-mikatammi@gmail.com>
 <d89121f4-b9cf-486c-bdf8-10d64ef5f03b@baylibre.com>
 <CAOMZO5CZLAWB0GO=44ivfyigaMTjHLcm1E9u1GYkiZOC3LF8eQ@mail.gmail.com>
In-Reply-To: <CAOMZO5CZLAWB0GO=44ivfyigaMTjHLcm1E9u1GYkiZOC3LF8eQ@mail.gmail.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Mon, 14 Dec 2026 22:54:07 +0100
X-Gm-Features: Aa3M54pzKGS6-flw5W4vklmUg5GlME8LNn3i5kAThD6yqBoChHwhek98JFq9WhY
Message-ID: <CAH9NwWdjGo76CjwXz-q=BE+W31m39UDAHSc9ukf-9AL5U-TNaw@mail.gmail.com>
Subject: Re: [PATCH] drm/etnaviv: Run the PPU flop reset on the i.MX 8M Plus
 NPU
To: Fabio Estevam <festevam@gmail.com>
Cc: Daniel Drake <ddrake@baylibre.com>, Mika Tammi <mikatammi@gmail.com>, 
 Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Gert Wollny <gert.wollny@collabora.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Mo., 14. Dez. 2026 um 20:03 Uhr schrieb Fabio Estevam <festevam@gmail.co=
m>:
>
> On Mon, Dec 14, 2026 at 3:51=E2=80=AFPM Daniel Drake <ddrake@baylibre.com=
> wrote:
>
> > > Tested on an i.MX 8M Plus with v7.4-rc5: jobs that hung the NPU as it=
s
> > > first job after a power-up, about once in a hundred power-ups, did no=
t
> > > in several thousand power-ups with the patch, and Mesa's Teflon tests
> > > run through. Reproducers are available on request.
> >
> > I found this issue to be more severe. My understanding is that the NPU
> > always comes up in some kind of random state, even on cold boot, and
> > this procedure is used to hopefully bring it into some kind of
> > consistent state. On my i.MX 8M Plus I found the best reproducer to be
> > test_teflon's deeplabv3/0013.tflite test.
> >
> > Running this test on cold boot 90% of the time causes a NPU hang. And,
> > critically, this gets the NPU into such a confused state that the next
> > job run will actually corrupt random memory.
> >
> > With this patch applied, the deeplabv3/0013 NPU hang is eliminated, the
> > job runs fine, and even when I caused NPU hangs in other contexts by
> > sending random field values to the NPU, no memory corruption was seen o=
n
> > subsequent jobs.
>

Reviewed-by: Christian Gmeiner <cgmeiner@igalia.com>

> It seems that adding a Fixes: tag is worth it here.

Not sure if that makes sense, as this is a white-list we need to
explicitly opt-in.

I think I want to see added this line: Cc: stable@vger.kernel.org

--=20
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
