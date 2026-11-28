Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83248606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 11:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QnTNXeG5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F086E10E065;
	Sat, 28 Nov 2026 11:57:11 +0000 (UTC)
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com
 [209.85.219.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A29B10E0E7
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 11:57:05 +0000 (UTC)
Received: by mail-qv1-f45.google.com with SMTP id
 6a1803df08f44-921276742e3so80121846d6.2
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 03:57:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795867024; cv=none;
 d=google.com; s=arc-20260327;
 b=YjUXCNVJ4mY3iYOE7Rpi773CizklZJlByMXLMfvN6QvRrMOvsfyJ7T1W1Q1JMtG7CR
 wLAtfAO3O12rmz+tm8z94h0j1l7elx/OIl/qxfuuH3PX7EmaRGX26U+2ny0EGeADOa9G
 LI6NUTxAQLJRJUvyvGGhjrtD22HeD4WT+oq9m7ryFeHQqBv6NpImQBlcSJOLoHMchBky
 aTudW69JuQzO+OQQCnS+AgwkEdYyNtdizGjX/qjlqPKUnwi5IYxZNSgqbAdJq9yK+Gg6
 amhBS2QGs06+czorfPilv94Tf9ORrMIgwZ581JBcazI0WQngJNLUKdpKQpVMYqTIfLOq
 T07g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=pO+fkVAr0bqXpqb3slH6WVkeYcbxuHUYXnMSGnc23Oo=;
 fh=w+96iirh8v9xzYoozEFbqVF9Qmca5uBDD3Eq1x1zpd4=;
 b=OPB5OWnV3bNkxaFJtgGQgMouHhSg9fzbE7Zz26oXiu1jESjntDyaGWeoIpR8drGNNO
 5NnClGW3n22h6Py770D2g5geox8ncKre6kEr4ytWGC7To4T/R69pSScw6yl/IJM0aOck
 tQBDSA0HZK93Z3U6IL9IwM/AqjnCQf0j0BN/Rzqeo+cohaef8Y3wtI0U6Lq0GTNbSvZD
 W2eL+5azSzxOW4HspbWGbNTJWSTgyq0/yihxVL+IbSvdjZKNpHqsNGp52QDEwYOFhsYS
 rxgDa75bLTvJfrWaVRG/Kf8fcn2sosBPYcXBL4Brlh+gednFO8pkGybl55R05BTdk5Od
 BFRg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795867024;
 x=1796471824; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pO+fkVAr0bqXpqb3slH6WVkeYcbxuHUYXnMSGnc23Oo=;
 b=QnTNXeG5r5eDUhp6KbjwzvEFJ7brw76dPs0yvNZKNVOvpa+oJZMGE96zahPaNlOie9
 lfEwN6EimYyMAvjufjHshVwF/eChJ3TR54ZXG3LmJVi5d4xmuBrSfuFat7CeoqNbyIZB
 MKKhPlRzaKDBpNn2jG/ySl2kp4v9kqcUMAgQ0l7X8wIyBjNCxptKuhNdr/av6cgMv75n
 pknZJZNq577gPfBWGzEb+CanccOY8Mx/eOaLVJAio326d9QG3RrNbBk2m8qHW84GjmyN
 5a14D6tlKCkqYiVrygJywCUAY8HRleeWnsTkgQ7LnuCXxrQYqowyPYFk89Qk1OL2gJVJ
 yTDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795867024; x=1796471824;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pO+fkVAr0bqXpqb3slH6WVkeYcbxuHUYXnMSGnc23Oo=;
 b=gVAQ2XvtqMr7WbVsu+HBSTXIXDOE5izNGrNIbc5TDmpZn3wmZHnhbqEMk8LkzzoGdj
 zTIwYJU0Q7ykQ0QhTPM95AML7RhRaoKo+WCVY0qSQQZU7aMH4gq8DjoqivXD/2OXn3Bg
 t8I2ONjNOQnBgTY0uCqRtI0fMLYX9nSHk9oOpBvHdXcsUWCR02NaqfxcdLPM9gmIdM8f
 kaRnDbN7J3o9TUrqH+Ee1gs0OOmXAo61XAIddeyLB3qdiFCS8D6z7s6Y0+OxA2DGA1xg
 SkoRwyI21sUBeczXt6WNo2McFrCS4JBn9e28Z6coGTgWw1ZMQVva6qhsrn6dZi+uLFJi
 Ui3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF7dYQLzobytJqjigYvmmTjk1CKitf/spncEqDKH00dvwAFdL6lFJe1lhNC4/czcr5TdYbOAUHKEtI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9Va7rz0BoAZ7OX1gTj3IeBApl88RTXa2yhLBer0ba0qrWI8Fq4
 Jxo3qjx+h+qPQVG21goN01rosXH7cTwK6bRYxS+fMv9XygE5gb7Ok/HIpgzARg1IetQ2iuvkK1i
 ROyucNitmhgrPo/AcsQTDpmP0UWTJ6dEvxUZKKicF6A==
X-Gm-Gg: AZFdTZcBqkwE4YIbpBA/S2RCdirhGHHFe+hwwCacKHCAOBohQV5jpsOif2+dxwRAYDd
 tgThb37hMuS8N9kzq7eI/Zz7z2y8OSHmN1ukRQTnES3BFFvdWot2gyC0I/ToPpnut+akjA1tDVe
 NBxRh4c7RG8yLNCsVa85kfG4dXep/jxLzK9/+wBkUvP+xxBNrSIiGJbXAcp2RRnjg2Apn2OEdvD
 nfT1MuKbVuursBG1g2wcHadHr1I9p8m3ZqGR+48clPglHhTXQusycsfp55k8Wf35bkNihTZ1213
 OH3QQVqr+/0IHqCixGnqTwVOaYkPatKsf3uyoGOKvfPXBlkGesmCiUVU+d/FMPssD4PyXD3uMBG
 0dy37xX5jF/iWw4rtOjEIRZ+BGJJB76TKbavcBElb/xhMA6SsUEWDBMTccmedRjjns9YoqVSv72
 MVktaO+QMQc8/PEdZlKGf6f9XtKIbvZra0w5o0RN9W
X-Received: by 2002:a05:620a:44d4:b0:944:a46:5c1f with SMTP id
 af79cd13be357-949ba9a3cddmr4674349185a.40.1795867024192; Sat, 28 Nov 2026
 03:57:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-ethosu-fixes-v5-0-52d459acdb84@kernel.org>
In-Reply-To: <20261120-ethosu-fixes-v5-0-52d459acdb84@kernel.org>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sat, 28 Nov 2026 12:56:53 +0100
X-Gm-Features: Aa3M54qNBEqtPjZ7TGseKLEMTlgJZCDptZfVFaaN0whu0pURN15ayQEVcC1qRrs
Message-ID: <CAPsqS2TFHzgZm5mdpQbS+H2za6fmHGinTR6sgzgOSAVW9evgvQ@mail.gmail.com>
Subject: Re: [PATCH v5 00/19] accel: ethosu: Cmd stream validation fixes
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Oded Gabbay <ogabbay@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, sashiko-bot@kernel.org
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rob,

On Fri, Nov 20, 2026 at 3:57=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
> The series was getting a bit long, so I split out the cmd stream
> validation fixes from the error path, close/unbind, lifetime, etc.
> fixes. It's a mixture of AI reported issues, different solutions to
> other posted issues and fixes[1] and my own fixes. It also adds U85 OFM
> transpose, resize and IFM upscaling support.
>
> The series adds rejecting OFM transpose in cmd stream, but then a later
> patch adds support for it. I did this so the rejection can be
> backported, but maybe supporting OFM transpose is small enough that it
> should just be backported too?

I think we should backport the whole series, TBH. Some of the patches
you have marked with Fixes: depend on others that don't have it, and
as far I can see these are all fixes. I have also run the series on
the two previous stable releases of Mesa and haven't seen any
regression.

I don't know of any other user of the driver, so I think it should be
fine to backport, specially as these patches close security holes that
could be abused.

Regards,

Tomeu


> Rob
>
> [1] https://lore.kernel.org/all/20260717061145.1478139-1-zhaoguohan@kylin=
os.cn
>
> Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
> ---
> Changes in v5:
> - Drop all but cmd stream validation patches
> - IFM upscaling also supported on U65
> - Fix U85 shared DMA stride mode and mixed contiguous/strided U65 DMA.
>   Ignore stale bounds for inactive weight and scale streams.
> - Correct resize bounds for signed offsets and programmed input sizes.
> - New patch to reject U85 IFM broadcasting on U65
> - Fixes for handling multiple weight streams and U85 fast weights mode
> - Handle accumulator size mismatch with IFM2 size and ensure ACC_FORMAT
>   is set.
> - Drop "accel: ethosu: Account for kernel dilation in IFM size" which
>   wasn't correct.
> - Link to v4: https://patch.msgid.link/20261029-ethosu-fixes-v4-0-4aa25e2=
2578e@kernel.org
>
> Changes in v4:
> - More patches added for existing issues raised by Sashiko in v3 and
>   local runs
> - Combined the 2 patches for unknown cmds and unhandled parameters into
>   one patch
> - Link to v3: https://patch.msgid.link/20260908-ethosu-fixes-v3-0-490fe21=
5286f@kernel.org
>
> Changes in v3:
> - Address Sashiko comments
> - Another runtime-PM fix for driver remove()
> - Add a fix for NHCWB16 bounds calculation
> - Link to v2: https://patch.msgid.link/20260904-ethosu-fixes-v2-0-3767738=
756a4@kernel.org
>
> Changes in v2:
> - Dropped first 5 patches which are already applied
> - Patches 11-17 and 19 are new patches with more cmd stream validation
> - Add fix to diable clocks on PM setup failure
> - Rework the runtime-PM to suspend after initialization and before
>   drm_dev_register(). This simplifies the error clean-up in probe.
> - Handle quiescing jobs before scheduler teardown
> - Rework the cmd stream register initialization tracking to use a bitmap
>   of registers instead of relying on initial state values.
> - Handle U85 DMA 2D/3D modes correctly
> - Link to v1: https://patch.msgid.link/20260827-ethosu-fixes-v1-0-346f9ea=
8791c@kernel.org
>
> ---
> Rob Herring (Arm) (19):
>       accel: ethosu: Prevent command stream export
>       accel: ethosu: Move DMA mode to src/dst struct
>       accel: ethosu: Track command stream register setup
>       accel: ethosu: Factor buffer bounds checks
>       accel: ethosu: Fix NHCWB16 bounds calculation
>       accel: ethosu: Validate secondary streams
>       accel: ethosu: Reject unsupported commands and params
>       accel: ethosu: Validate all feature map tiles
>       accel: ethosu: Account for feature map element size
>       accel: ethosu: Validate convolution parameter
>       accel: ethosu: Validate accumulator input
>       accel: ethosu: Restrict dynamic IFM2 weights
>       accel: ethosu: Split U65 and U85 DMA length validation
>       accel: ethosu: Validate OFM transpose
>       accel: ethosu: Validate resize operations
>       accel: ethosu: Ensure cmd stream is multiple of 4 bytes
>       accel: ethosu: Require active weight streams setup
>       accel: ethosu: Support IFM upscaling
>       accel: ethosu: Reject IFM broadcast on U65
>
>  drivers/accel/ethosu/ethosu_device.h |   32 ++
>  drivers/accel/ethosu/ethosu_gem.c    | 1009 ++++++++++++++++++++++++++++=
+++---
>  2 files changed, 961 insertions(+), 80 deletions(-)
> ---
> base-commit: b4d01c788bfa50dc65ffb5fbc9db4135004c0e01
> change-id: 20260827-ethosu-fixes-ee58386e9000
>
> Best regards,
> --
> Rob Herring (Arm) <robh@kernel.org>
>
