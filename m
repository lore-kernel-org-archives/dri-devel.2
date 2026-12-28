Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E533606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qyd1UPVh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5D7010E1ED;
	Mon, 28 Dec 2026 09:04:27 +0000 (UTC)
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com
 [74.125.224.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B24210E1ED
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 09:04:21 +0000 (UTC)
Received: by mail-yx1-f52.google.com with SMTP id
 956f58d0204a3-681fc99628bso3445138d50.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 01:04:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448660; cv=none;
 d=google.com; s=arc-20260327;
 b=sxc3SodWtEXgqp83TbmiA1gL/YQnZGdv2XYi7wS7x3D8t2FVo80My59sfPlYK6CdSv
 X71ln6LbHWN94jRx4Ovx9ga06LzHjT7d8dy3HR9dYLejAumwFjoExaEFVYq9QEAoD4mO
 6zbmb4Pt3+4t8FwztUwDFKHwqD9Rd+yYrVqVZHw0gG4YxYhdP07H/wpH0X/GHUglh4XL
 A9ZXIkfMeXL0EHHtDVOy6JCg0LGSKL0W7uNSHCLPqYCmJEujYWo4j88NvnxuCl7NqCFE
 NveziVG0OQHorxX4wzzS5nWvwu+aO15jBOyBsVgRoWaUhUXxAqgJ2bpbmHSkLSqw/mh1
 zMIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Ri7H0OthfJSSAWlI0kqrNamda8gOrMhcMhxK2fu4KtM=;
 fh=oc7uI3XE6vrcMnzGp9xyRt+WDeTeC12b42ZFWTDklAk=;
 b=ehMY9LSVVuLJjCBoZT7eJDws+pudwNAerfUBZMg8nU9jufb24TpZ1x01IScDuXOIon
 nrtBInYncuGNoi/KtS/0h/FVIB9ublGljdjLUcw2cPk/s46yAeOrBWXvRS++byUpvzyf
 cCd1lLVhrzCkw75li48budwusQpf2Qug5OtGCO0zNq97AxZBmKGicDQgaQN4wLDFio9p
 V1DzCzfLu8TgpXS1c+FUApZ9eW51d4OTMnoMH60pjklWjupNPQAzfYQMljYSXdf0LRKe
 QAj681WMHYMhHu1uuS6AH8E+utXuLyPOmbqpExqENe+e+lMhuDdZIOqkXLablG/FIB9y
 e5mw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798448660; x=1799053460; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ri7H0OthfJSSAWlI0kqrNamda8gOrMhcMhxK2fu4KtM=;
 b=qyd1UPVhDrJXIULQDNn0WmkqWfYVcGNNk5BDcUqbIKeqelfbhZX5K+dek6GjI5moWZ
 y+ZMHWGN90eJ1I9d8URzLZeC8R44HXviryiBTI5j6hQHgRjvs+ItQqBGKClhHD1u+O1l
 zID0L05bQ4yOQP0zwf8pbc40TSPOHv4AvATbTImJyU0pXIuCSu7fDYafQLWGE4BsKOdI
 PxO4BH4FwRMedEPlBl5rcNk+cv+giAmARLds8KBkLyrjmlWCj5eo1fXyhJR10Q/6xdD6
 ox60/7m5TrVPvgsmd/8MYMqBbzaHYE0bCiZ/tyQA9Zf7ays65vsLLDpmLgNtCO9XOgkS
 D7zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798448660; x=1799053460;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ri7H0OthfJSSAWlI0kqrNamda8gOrMhcMhxK2fu4KtM=;
 b=WkzYpHYEUZsFMbEPtinB0VUj/dyO29zgNKTsGzlx2U3clnENPIKPOjeoDRxRZjb+PE
 WMLL4F+yPcq2tQBQc05QOfTaAs/mAW/6ZZqaWoruCy/UEV8QalIz0Q0H2QJvcTvVII4l
 wMBJBQ6YwJ2R4EVi509ToVmQ6+Cup/JuLfraT4J98+0kCQ39Vh/v42TwVEe1Jv4sDAaj
 U2lbWsie10wtxsx0iGdjxOFGiA1NsXD86tElmW99znrnWeh5JmsHgBZzZiqXXH/FRcd6
 756h+iffb6h5STszDTrXo94tJvuTXD8jX0bb83PIaW83BdSFQ6zGULPRCDt+lLTgLOUq
 MDyA==
X-Forwarded-Encrypted: i=1;
 AL+hErG0UH4tJKQozuChWbC97mdWpI7MeKH+71zSR4z9XE4WBuumKruqwH70XYEP6pOyfDSXr2Snu5xKrWA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFJ73gxmmJlGvDarCTGC+7re/Xn3uQNMfFvl8iOn5KCe164w05y
 0X/hblBturEjryA20w24aunR8DKaAcubW3LZBK9/peKdCDiuoxF300nWO7SBGdmqkPsx+D0rk34
 ae1WdxJomZoNmnHNHHCqUyjDx/0Ien90=
X-Gm-Gg: AZFdTZffmAh1yigx6iaoORXHnoR/oZSCRuCzWbUQ9/R94hkHu1fowXyJKUpU9glRTDx
 rY9lhbDMb1zLDvlmHZNJvmipyxGpJtK2qcOk39qzL/PbAc6HidEpK+hTSQTJ6Nx7cQQSx6XCGny
 ztR4qZ7NmVv+ccgeld3aIKf+JBEvb1uzy1+8cGYdrWUo0hiYSAtKmroODmMPRo3yTkjj+esfqca
 uSgYsXSViP+zBVUgVI6y4jhoPOLqvDUjaulWTt4voZhamCtYa5ONhT/DVgGyNZwgMxVbZzNKyWu
 CQeiU+UbmogDogZwNNR1RJoX+1sE1Yonlu0oUMTpSBPRHsnO5KC4/cWDK7KxdZi6wxr9skxZnaD
 hOR1pWOI3pwNw7JM+lr8gcD/ucc/Vz6c03h8tV4MFWV87QIWqAVbjP1m7djPOREib03KchX97Ig
 1AmsaGZJR/HnyDnJoefFvMNghUhor1XnrHpYwwIDtO2rTkQCmAxV3wFE8vkO2Wm4oUcStfjLUkK
 B4j0u/SFWaSgWLtCyRAj01UUiIucqdww3C+98wk+EpyATVYS3IcWI6K7Yb7GDcKkqF0d7oh3a4S
 1N5qJHldGJdFBdv5lA==
X-Received: by 2002:a05:690e:14c4:b0:682:2bed:d04 with SMTP id
 956f58d0204a3-6822bed1080mr3671609d50.68.1798448660239; Mon, 28 Dec 2026
 01:04:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223195533.698589-1-teganjain527@gmail.com>
In-Reply-To: <20261223195533.698589-1-teganjain527@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 11:03:43 +0200
X-Gm-Features: Aa3M54qxGRXcTbSCcMAnT8Ot14JI_918msrCXhCoik5XACVIVhgHqoYC45_GCVg
Message-ID: <CAHp75VdhUMBy-KNPToDjfEOv3Q1HxRh1TQH=kNryOYiqRisjLg@mail.gmail.com>
Subject: Re: [PATCH] staging: fbtft: fb_ra8875: fix newlines in dev_err()
 messages
To: Tegan Jain <teganjain527@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, 
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-staging@lists.linux.dev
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 9:56=E2=80=AFPM Tegan Jain <teganjain527@gmail.com>=
 wrote:
>
> Fix two missing backslashes and one missing newline in dev_err() messages

Missing period at the end.

...

> -               dev_err(par->info->device, "display size is not supported=
!!");
> +               dev_err(par->info->device, "display size is not supported=
!!\n");

While at it, you may drop at least one exclamation mark.

--=20
With Best Regards,
Andy Shevchenko
