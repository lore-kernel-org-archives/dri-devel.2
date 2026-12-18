Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780EE606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 01:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKP0My64
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDFE410F1B8;
	Fri, 18 Dec 2026 01:30:49 +0000 (UTC)
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com
 [209.85.210.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A11AE10F1B8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 01:30:43 +0000 (UTC)
Received: by mail-ot1-f49.google.com with SMTP id
 46e09a7af769-86473d9d91eso662067a34.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 17:30:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797557443; cv=none;
 d=google.com; s=arc-20260327;
 b=JgTtuLJEOnDEHq7Ho7Kq7CBUW8wEKlOQlagCUPV9YSOsXzInOlZnhkvwoowLsEBfWm
 Y0dwhL9dYuZzo5AGglR32rV/uodPxTtcbk572ZTaFo7+oD7sgdLAMQxhLR3FQ6lWLbIO
 /qlrAzd2GJPHAWX0ldS4b9zMU1T8PO604CvLc95yWxGMkWlKezbjs+up/6PGHAnni3zA
 9JA3JlyEE5QyVM24oaBr4I5TNJ8thPNfN6ZtOihi4PzdBW/uBTccC3BNk3Ho9v186/TZ
 3R/8O+zguzvLZ5WjF+GuuOJOVMdb+lTPR4mHPiG1bjnKBTl7dD5M3KArJxTUgT2YxH4Y
 8joA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=BbKlCioDG+g7Om7PI9OmEeNVUSRKyDcmyHYlGBXnK8k=;
 fh=0x5ci1NfwjSpwMKEdi8Qd3iQKOdTys7b0G3kcMO8Cqw=;
 b=O6UwTlQsZ7RUrT7iyAcbtlu0ZHPc6DZ3MUySM3zsNoUDjpHZIpnoe+c42DKWxbvUs/
 nQlg7thKiPztakZ10hSRxnmImwmoO4tv6I3wUr7QxP3cyYyz93mY2k4cqqUQXA2T3cyD
 pJCAS3dGMZJmzR7LiRsreAIYXR5Emv5XkD9U76KjUMHll8IlQhN0FEcYw8+Ft7oP9I45
 kzTzAwlRVQZUdVyYKAlwrTFYIXeYb3pYiAhIend0qA8yGlvgoxCTOO4F0bA8aItnFwWA
 uhWNLwunDKCDci/tN7mxNUDETVi5sjmEPGz8B9FR5BhCraHQh24l6/zJpNjTORAP4ID5
 ctnQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797557443; x=1798162243; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BbKlCioDG+g7Om7PI9OmEeNVUSRKyDcmyHYlGBXnK8k=;
 b=nKP0My64wc4ozvIfPXNevTs2E+JpfzkXcpa+2/7j1+PRKzvWy/5Xc0A0d4rXKpc3mE
 HszIpNd7sJc2uIoU1zRSSZm7LJtlfPjIwAEl4vpbRTuikhT3uJtQse1zL0ug9XuCQyet
 9CXbx+VomYe+1esmieCaNmH/fAtqUpUX8aT8O+h/x0cXLvzFI/fBrXHT5ISbAgpFgri0
 Jac1840VLo1YsfjI6cCGw4SfUZJIYaJa78xx4ZtVIawdysDfYczFw1NJ3VScPa/8JBLq
 Y8fGyyCOjARqAZxAog+z9xlDtyB4x1L/wASoDIED2KrRjC41xx4n4SIiW68/nDQfvKIb
 GAXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797557443; x=1798162243;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BbKlCioDG+g7Om7PI9OmEeNVUSRKyDcmyHYlGBXnK8k=;
 b=KbwlUzQf/aBuOnqACLf1NY0ULhFSs0gjKK8FjyNCmMnFYjgsqVbnrSlQIZ+0qc/pAX
 5ay0a0ZfxtxOBsDMOHPWBXDjOb5Lq+TGTX6RR9Bn9VUeXdUPQ2zXrY+m0YN79XLGXfmX
 xjxuqWSwz/dv9GLLC7cGrZcJxEs0kqzJ5XLnUX/3yiWKSiPwHtzLHhQj72h9dcwngOld
 u03LH+HtapqGcO2z2tXhsbf+6o2HXqyK//JLn86NHthMs2e5qhaExKCZdzgFYoobHh8C
 8Tn/SWcq+/TYTg5qQZbTcPrnOvPWH69Xv0e44ld7Ysvx9TQnVWFR80f4eFBMsyclSn7Z
 Vm1A==
X-Forwarded-Encrypted: i=1;
 AL+hErFI2MGKWmCFL+Yre5F7FehtP/liVrfG0T8zKY+MYiFLD3t1bw3ZIYTCvkyCKmQYxcOGaMgzfWKTdYo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF5gts9P4SmcHZ1ACUiuU1Pdd9JlABHw6a+uLWtTrjHWjtuapoP
 64npBYYbIkyZ497r/h6lg1M9MJYKa8zIfEuWIB0arjBpBtmzwk3WDnzDG5WorZWvzduMfTp6yA6
 h5e+c6ZB+prUdP2ptruZPEfJ5JG4IY8Q=
X-Gm-Gg: AZFdTZft5IzHejA/GrjhADb2/EEPF9OWJDY2RJFENg8s3E9HRS1RUeGW0BmiLxTMCIy
 2evUYmZgMBFE+YYkAGNpkvuW71MO6dY/eE0DZDMAcHqlvU40j7lu9nvSIlpdL/SIxkHGpV9/xH4
 7CFeo/VWNitV7pw7WHX3t23tpbSNdBIdNIKZ3zSrXVFdCU9jddrEZhVKf1M1y/7JbULb2NYElZf
 /vbwa2eTZF/1YHuFT/OiDlltKr2J6Igt8Z0USX0Y/zJBfeWx+wcc2vfQbxt7I9SyT+yUn/TDnWM
 esMjEW1ltpXpOSM0+UtfCmpzBr3Ty4P1D1UvyHHBN2OLgxWHDuY5yEmXmcrkpPzaYCjLS1FQpWy
 H5VF0dwxuPaFRpM0ld4gGaa/hdLOTV2WhBaouHTbg7MDVgFN3kg3+tUC4IWxUDac+Im/KBSF5X4
 Ef31qnCcfnSOr8TwcwJj/9jRHxx8qKS6+dii+rNm+q9oizcOKblA==
X-Received: by 2002:a05:6830:681c:b0:861:5b84:4fab with SMTP id
 46e09a7af769-866304ac26fmr2861524a34.27.1797557442472; Thu, 17 Dec 2026
 17:30:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208085104.2881023-1-wirsbf@gmail.com>
 <20261208095633.2973963-1-wirsbf@gmail.com>
 <179748699816.117346.71334272489562196@gmail.com>
In-Reply-To: <179748699816.117346.71334272489562196@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Fri, 18 Dec 2026 09:30:31 +0800
X-Gm-Features: Aa3M54pjamvgIvN3_x78mvXhqeS4bqEQQ4Usbn-DsyT9460bY9Uu5kq54YoNO-g
Message-ID: <CAKGbVbtf_g7oH0BETtcRSArcBDAxFuX-0iS9NiH1vf5kL4dw_Q@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] drm/lima: fix crashes and overflow in error task
 dump
To: Li Sheng <wirsbf@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry, I didn't receive the patch 2. Could you resend it or this serial?

On Thu, Dec 17, 2026 at 1:56=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> Hi Qiang,
>
> Gentle ping on this v2 series. Please let me know if any changes or
> further testing are needed.
>
> Thanks,
> Li Sheng
