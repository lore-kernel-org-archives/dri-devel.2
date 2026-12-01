Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BF1606A32A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntQudWLt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF1E710F53B;
	Tue,  1 Dec 2026 07:59:53 +0000 (UTC)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AC3A10E38A
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 02:04:46 +0000 (UTC)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b413997581so7721369a91.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 18:04:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796090686; cv=none;
 d=google.com; s=arc-20260327;
 b=QRL+jOzSbSxEcKJfFHXGCAoWsmpJJoi/KsSdw/kka3n3xumvqjbO/A/8hD3Wrmpl93
 2Z5I65hZhgU8Ehmv9E+pDNRbBc31C7pGrcCrHt9BvseDNoqh5lDIhPvCf76JGEoHwO+W
 UZ+j4RioIqhjLfrzAa9tGf8Mg0RKrAoWI9zvvUVggrMBv6BHPW7hXavR3PuK1Zj6yahU
 8fqrxGYWbNDo7XQ43z78B9VKAYcvef7a7AhB99HZAAc+n90MI9M5NOL25nyRnUFaowHM
 rkPZaw+0sX0iGXtuAih6d0L6FwVdC5Uf50mtGsIaHRtA98bm85H4VEfuutR+zmDYnMaC
 NW0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=46iKiPmnEG1Js32hKOf2Lc0Rqeldgd/2dL567RG0Y88=;
 fh=hHrEv1Lh3junjVTo+FI6/nZmc5c3pzGnWsoi8HZLDdk=;
 b=Q4weZxQLIWGg6E8wP33cG7sCjAMKMcTsqwH+/6qj4p/P+qePEwZmD2J9yzk6nXRTAm
 92LWslAJYLXPvzGyZFW+NJfsVCwjamDHydiyIqARDBU9RB7W1Nm3Tgdi54+jhqbb4V5W
 Kl1EzHn3Xwncf3/ulEEyIiKVgaKRoEs3laXxG6T4lIJIPwrA01XGZaQqPcDobyTl9gx0
 yOIi+TPfTEqzgDlY8C703XRzzYxIip4CUSpcozjO2QlCmu3/sJuzNBayUl0VZt+k4pQE
 AQtLHJm/++oObeOtA3rsvSA9XNhWjcww+KqSILTQSjVUCjef99PT6JPgGe258PHJPNVK
 JVxw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090686; x=1796695486; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=46iKiPmnEG1Js32hKOf2Lc0Rqeldgd/2dL567RG0Y88=;
 b=ntQudWLtO5ju/8tu91NF6F44Lnmt9eOljtTA3+G0q3ox6e09CywWfN/NBk0bZCJnbl
 6NdOoVsrnnPNCZUW9/F/2m6ZH5kF/o1MtBovQFgN17fvmeLuUlMdQTHlOCCdVrU9ah6m
 V6xP190ocAr0jHvVwiRPCOy0ZUGHsv7WftYSNrZp+IzTttUZqQSqpwS42trW7rtqeAhU
 H55sO7c+MrLkcyQwsq0XGWpOsf1heYZ02sPWeoBxMLRk9dZiu+t3SYrhAlwpbKHt+I6R
 teGO2bLjKxbt3ZsQXsKQbXf4mizmz5cp8JuVGXts9Q+z4NMAWm05+yx4sI1OjJxHas+O
 iEHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090686; x=1796695486;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=46iKiPmnEG1Js32hKOf2Lc0Rqeldgd/2dL567RG0Y88=;
 b=KDP+hLhPe40VaTRCHEqxSQtR7v2wtlwlEt48gC9cdSqTl0V9g9vEIy7sK7tTMFYpkn
 +FE5NQIimvuQhbwbXlADdJJ6Q0RcfHOIFJONTTFdr1Z5On4x2vFuAOfsJsyQP/NZ7Spv
 iowBBxQmLE9JTsrpGh3HUm8uk8vHjZ5nzqsbldMUS8uQkprJJvacIRI8GFKZq4ODOHCw
 vA2Sg3SmSfqJ4awVGRw62htSIAGIcfMo/EICqOx0qZC0Z3tgyn6NclgYtrlvBFJowRaM
 /V7NAXWAuueqXycX0UJhFNW3T6NxYXzlT5J0b1ZTuK+4vwejlTZ2hU1CuTcpiWCTkWue
 cPPA==
X-Forwarded-Encrypted: i=1;
 AL+hErHiPcL8Doc2haMO/HjukukuOvdMBwDTA96R0VrcdxwN6IlFG13AzAGItIoyp5hVZt0KMd8KVL27EBE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8KWXy4ayEOIR/zW+00LtAfNVbbveFTJ3253nCuOy4ctOQf2af+
 K6YJE10ery0wbxlhI/Rfg3KMTZKRLAcr3NU152JN9hKpqLHpdnGnw/z3PVf3G3yaTZMl/ZELZSn
 jy1c6ZzKqegH6Fh1HaIEyE3cN4C/f5jo=
X-Gm-Gg: AZFdTZdo7kVk5o8gv5Rm9E8TQcSdITWjobiRzIfQi57UMA9yjktsKkVU9ePkOw+NCAk
 4qriMV1HQ2f7yT9aU96nbnPSUr9RdcaOfsxElSybOW3gvABeDKACga4Ek2DYneUFpilAW80rAdH
 qMXoxo18pTfMld2d4cShJIYI7hlyqLaxE5xTIBbkt1zBN88NqvQij/n+kopaosslpa3qL2n6oog
 5A7BbVYr1F5pgm3pm12bSav1cRTa3GMdSebHnSO4FucVkC5IYmtm1pg/6AW8+3KQt2CnJMNoU0w
 uUy5MIUB01EmxMdXnHRDvQ/hB+ggekvUcroEF1b5/0GSuPxA0nFCZDj++6ELTcLjBO/PdIkcVW1
 4j/SQzT3DMwur1K0zTFI8nlLiwFRK8k6N64XgHXhYZTikHS4tAEvXKD6XSbRa+aMcCP2VNm/Pdr
 QTmu8Ms8BK2NtPh2DYbo9gjtg6flj6CVBM4BWBufzBJPRpcpnL
X-Received: by 2002:a17:90b:2c84:b0:3ac:a203:e092 with SMTP id
 98e67ed59e1d1-3b41c7b6864mr32683568a91.1.1796090685528; Mon, 30 Nov 2026
 18:04:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260707093004.987846-1-phucduc.bui@gmail.com>
 <TYYPR01MB66037C880744AAB6F6EA875A864E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
In-Reply-To: <TYYPR01MB66037C880744AAB6F6EA875A864E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 1 Dec 2026 09:04:34 +0700
X-Gm-Features: Aa3M54q1gH97RKZuuTUijPawJ8qv_-OJsNlALQxC5gEjN9rHpBkJwbW9H3jUqRw
Message-ID: <CAABR9nHpsLgEE1a2UJrJBTDUDjjYjHq+pd8A3EuM9yZ6nX4_Jg@mail.gmail.com>
Subject: Re: [PATCH v4] drm: shmobile: Fix white screen after resume when LCDC
 is stopped
To: Biju Das <biju.das.jz@bp.renesas.com>
Cc: "laurent.pinchart" <laurent.pinchart@ideasonboard.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>, 
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
 "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>, 
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,


On Mon, Nov 30, 2026 at 7:34=E2=80=AFPM Biju Das <biju.das.jz@bp.renesas.co=
m> wrote:
>
> Hi All,
>
> > -----Original Message-----
> > From: phucduc.bui@gmail.com <phucduc.bui@gmail.com>
> > Sent: 07 July 2026 10:30
> > Subject: [PATCH v4] drm: shmobile: Fix white screen after resume when L=
CDC is stopped
> >
> > From: bui duc phuc <phucduc.bui@gmail.com>
> >
> > The LCDC on R8A7740 may show a completely white screen after resuming f=
rom suspend (s2idle or s2ram).
> >
> > After resume, both Set A and Set B registers are reset to 0. As the Fra=
me End interrupt is not
> > generated while the controller is stopped (DO=3D0), the hardware regist=
er switching mechanism is not
> > triggered.
> > Consequently, Set A remains at 0x00000000 even though a valid Start Add=
ress is written to Set B,
> > resulting in a white screen.
> >
> > This is a timing-dependent race condition. In some configurations, debu=
g options slow down the resume
> > path enough for a Frame End interrupt to occur, which can mask the issu=
e.
> >
> > Fix this by priming both register sets with the Start Address while the=
 controller is stopped,
> > ensuring a valid base address is available immediately after resume.
> >
> > Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>
> > Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> > Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
> > ---
> >
> > Note:
> > It was originally posted in March and has already received both Reviewe=
d-by and Tested-by tags. I'm
> > resending it to bring it back to attention in case it was overlooked.
> >
> > Changes in v4:
> >  - No functional changes.
> >  - Resend.
>
> Applied to next.
>
> Cheers,
> Biju


Yesterday, while checking my emails on my phone, I accidentally tapped the
wrong icon, which triggered a notification email to everyone.

Sorry for the confusion, and thanks for applying the patch!

Best regards,
Phuc
