Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8A9606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 00:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZuQBgNH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54BDB10F12F;
	Fri, 18 Dec 2026 00:38:26 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DAF810EA7E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 00:38:20 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-5603d476bc8so15455001cf.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:38:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797554299; cv=none;
 d=google.com; s=arc-20260327;
 b=Ez1RqpnMPBqVtYClHpmCQaW1INfjMzeHRoBDIsPv6zjodmr/U8kyAc3N3vYLQwiqIK
 GCoUQddyihqXxy21zwntmht6M4x0yjHSqvYTcbg+bSufs5XvQa0Tdf0LDOtfpPQX/Vg1
 ualf9DAS9U7iBknshiecyf6C5PooBTGknxQIevEo1gvUFF2DEBYous64LEqtH8r8rkpO
 DstSCRChLY90fRIYthA1H4Cbh1oEHeDoXULTmdqxl8/C4pa4k4Eg9zTyFMhOpxSNSsAT
 XS/6swV5MfLwHm5oas8SInzz+T43G8dgs0fBl7h7NvDlGqQi3ODpmlic3TOypqsIPm0M
 4uiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=MqB71mlmFc2FpE4JdWbwIZoA6ZCSnHBON2E5dLBOM2Y=;
 fh=mgs4lvrT3FotnF3NsCBEfj/YogRgeolSTc5IoynxdI8=;
 b=cQHhtV+nwkzTVohMa4nsc4pzAlLSeoP5R/6zU0MucXYelTDlf+qO/WTT0x4vR/3adV
 92PgWwbygTExyH8/eb3BibPXjwPOd/qonwb2WtvQMfpLJZN9neOH8kIAacnnr52SU4ZS
 Il12imNJEEdXVftvDzCVBagfzeO2yYjKuAjT4g0ssGCUdkAQpP227hSSAcvF26VJ8p7o
 3pysIqJV35uLXs1fpaWWg8o9gtpFDvsvODw3ApeKUFkyjH8A+w1+2cDEH+4X199nsiLE
 nRc0i15+e92OLtD+6hrltXQJu+DcUREZU+Y4p/hEDSJBT8U4VCSZ6ngKq+8RNLKP2K65
 +VYg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797554299; x=1798159099; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MqB71mlmFc2FpE4JdWbwIZoA6ZCSnHBON2E5dLBOM2Y=;
 b=VZuQBgNHfZG+a45Pa91HGK7TnmEYKZbmw+nbdyChA4wrITHs+r14USSOTQzh91Ulzb
 DvpcevB3QuCKMPHUgzTUMLLpoKKnbv5nwZaRr9sAIOvujFOqu6iUEC+gcfjy8XSTgCUC
 jNQh09H5w2lYSF/RS1QKINx0Bs+5ZU7DiqUzp4TvKXVN0OjmQAiOwTiXIr/wuEjjAR/O
 TUt2fxpv7oVdF8bv5JNAY8jGIh4XpxoYyTUyd0zalmGnsd1RGUqtEEJhiut8L478uevW
 7Gol9RaG4fIzmqfhraJYv+vgMHy+CFSMoj3OLf+TCGxMURAXBcQmV1SeYV+kdujVW0bh
 n9oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797554299; x=1798159099;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MqB71mlmFc2FpE4JdWbwIZoA6ZCSnHBON2E5dLBOM2Y=;
 b=XG+AOVaFpkxpxH/XF+Fj5Azt26pUUxdYNcSGLaNTYFaEHFneAqwnKN4eDCs/SKNFL+
 7A4vXrZ0Ck235Zo2a6ML93On3HtiWHJJmW+jSfcp95ztS0Zrub6FROxT/8Loye3fhnW8
 J5xyh06T+7HxmgH0FxpqOBbS8r/MbnrCF4GBw5qUy9JRgKivKGDt7pd1QZFSeZAh89fL
 CUsoGTAWMnReLeFaRygys6yGfB9AIQmGv/bkGhAZ5Zl4KnplcrxFU3zc8Lv038AQ0JwT
 8VDLzhMP9wez4xq9XiOOOJIIeERY5U0tjQR6ju1tBByUUgvSTviO43PYk60E1hniti8h
 2rNw==
X-Forwarded-Encrypted: i=1;
 AL+hErFnXsxtk6cVYxeeLjmLl3UXuSDBK86g4BOaxbAhM+n+feP45l0gSSTbTVL36gK5Sy0JfDaUFYPVRXU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFt3STYFCxl6QpTJ90HV5Gg6j5edv6NFKm91P5+Ny2H8oY3AZxt
 fmqgFlea9JHp82wKlyMU+Fm5UVBW7EXdv6du/aYWncW+OFGk0XCUlhv2NfdLYCgGJvHemoSAwdb
 Tz/j1z8BZ5Yw8Z8qOnDTaQlr5QghgLG0=
X-Gm-Gg: AZFdTZcvajkTkJ+MXpmYKY5tcJz0uuB3GfS9buYrPWOGR7BLjdrebUFl6ocRVJZqexs
 ATz7NUKGJ04QQyiSpNnRS+ui0OyxVua9veZvmKIHvTW2SO+7teXej+7M4tv8pS1rd/lTrxt77fV
 LVIeHxm6VdKjLw8bIgMFvFum2k8jRX1UqaaJwsimR3K4ykllKGbEktKvojd+jH0YjX0awN9frF6
 IKUQnT/tyTrHgI2iyk2/0p6CrEkShaNDOQmvl8CKJSay9aLKnnmx3t1CwY3LizxUFdQPAOm1Qkf
 rViSCUQ7MVY7gwc+dDCfPQvC2PGZUswq5sR48/GnGGkVtZ5SBsea0OmXcFBfufcoWgleVnu4X9M
 EcXcr5y5CHfDrSKcHwtlQiRdqpOODahmItBrg4kRTzYU8+eo9B+3Kj04zptieFyEQ66hRw3O29J
 Z6sANo6z97r+697CGlM52ma2hJ5ZxtzUd78/DNbwXUKF0=
X-Received: by 2002:ac8:5f54:0:b0:560:26b2:8719 with SMTP id
 d75a77b69052e-5605d06a0ecmr9397321cf.45.1797554298979; Thu, 17 Dec 2026
 16:38:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179726111635.85809.18138761194638772466@gmail.com>
In-Reply-To: <179726111635.85809.18138761194638772466@gmail.com>
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 18 Dec 2026 10:38:05 +1000
X-Gm-Features: Aa3M54qETWV-VSqOj8T7TsM5Nzo6DnAVXH-SJFh-R1VtHJ-Yg8vEtht_pA127YQ
Message-ID: <CAPM=9tzJ5du1BOsCL0rMXJ5yR2G=QrLXUaPs1AbkiokcHM92fw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] drm/nouveau/gr: Try R580 firmware on GV100
To: jedace07 <jedacev07@gmail.com>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>, 
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 03:56, jedace07 <jedacev07@gmail.com> wrote:
>
> Hi Lyude and Danilo,
>
> Would you be open to shipping the GV100 graphics firmware from NVIDIA
> 580.196.11 alongside the current files? Is there a preferred naming
> scheme for a second set, and can NVIDIA publish it in linux-firmware?

Not unless some actual non-AI has tested and validated it on real
hardware and can show some use for it.

And gets proper redistribution rights from NVIDIA for it.

Dave.
