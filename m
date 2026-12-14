Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40531606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEi9JXVQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A300010F7F7;
	Mon, 14 Dec 2026 16:43:03 +0000 (UTC)
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com
 [209.85.167.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABF7910EC1E
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 16:42:57 +0000 (UTC)
Received: by mail-lf1-f51.google.com with SMTP id
 2adb3069b0e04-5c3a2d841cdso2949704e87.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 08:42:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266576; cv=none;
 d=google.com; s=arc-20260327;
 b=CPc+m8UQ0WzVEV3Ak1xGcGamkIhP4wFbj0HOHlPGqZHV9g9Xna4BwQNiH/ZPhQJeSh
 20Lep2LELmrcNKW1HXKL+KwzXOddC+wlKja8+YIec83OU1wfRAequdkSOupQjlIXLvcv
 k30XsdVBnDmAmx1vdMsXM5UmF1RBPg7FO5NN/dkYXi9cVm7E5ypHeeBJljimVPQPCXJa
 mPndkQqgj6i+P4Ki61nzE9suwi4f5ezF5t/GRCfCxnjLHLqeRecZYvg+Wcb1Sl2NeQDC
 Qw6vEsXXpb32rvR/4jsipRoPI1Oi1FIwesCepq+mIGiEiU8Mq22shL6NnpuPIlL3+gEf
 HLDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Nx3MX0Fe3S6LsGRjxBwfNqEg27gYYq9FE0qKoa5D4zQ=;
 fh=vP/Huxk0TMQqLlJFfDyoVGfyLHnw/ZXW8g92UvJLZIs=;
 b=RGTN/arpFk19Fw4Tvp3wxsYe5Ctp/SNLz7PTF2/dyyTzupOGLnMClB4Pd7Ai00HaeK
 2ybvpc6BFtd/0hwjTqTt5LsxGBDDDDT9DCBLzU9YijMuNRVU4trJGm1VAsAYmiXGngi5
 IZohmcQF4yL57TJL+uwg0FWp5pXNXkuNKPgSAmbyQPyVPqq079gas5LOFZhmMxOLFfEx
 yN0yoH3EtfDHIFHgKmhFQW/AGb7fLO+Jc2YsIvFioJHb0nitdvnLlvGPGsVMLwMe+0SC
 SolGCQDsiDTuzL305QvX2O/ucHhD+Xw4AFhhyA8+but5haC5r4ERZqPVeOZJ2/MIPRxD
 jecg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797266576; x=1797871376; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Nx3MX0Fe3S6LsGRjxBwfNqEg27gYYq9FE0qKoa5D4zQ=;
 b=SEi9JXVQE7x8XO2PmJQSAA9VwvMwhGPlxjbyZ340VugGuP1ICUy1XWql5xtBXEcYH7
 fHUEsN7zd4Rr1kp6lE9RrRalQrEOmfVmKFXsOhfnMoOL6PFPKmDO9kTj39XXF06h8La2
 dRI2ShBfzTiyH+5+iFuAc2dKd9ADnkv/+rbarx+9ib+lv7wOBzUzOdm/dG70zhFqyifI
 SgW0RciSaqMS/5V3m9/43YWeMUZsdisUslXZ1nMk4XOtd+Xb+r0iGhl1i6gpuVkbS0hT
 RPVHz5aISPsX+krv2ICPI0ebSPIK3sDckN1JkW2QC72uCIHP05SOm7cu1a7AFYYdy/nn
 2VJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797266576; x=1797871376;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Nx3MX0Fe3S6LsGRjxBwfNqEg27gYYq9FE0qKoa5D4zQ=;
 b=hqGhiYLBDwvZzP5j0UFoVPS80jnZywliFoql4z4YsLEJMFpKE3pZK0m6SBqGE1hqMd
 wpq2S2l8G84SaqXhR1usFrz/t2ddyJIwy2iVMU57cSOmIiGDptXZAS1XR98SnHJELWl+
 YWJHmIRPDPSmRr7IFkDux1Io8leFU0McT0n0xLHd8deMT9z4sGnUPav37AX8fOv96ztH
 APibhqa4OyKTWZg31qshauWwMvpF/Fg3drk3Tz/TGnrDGoPTEXHev696JBuwxjhNt+F2
 3SdzSQGC7cjF++3W3HwJxzBHZTW62blFjaHyr14tTAkFuRV7DsWVuoK1wDSupbikzdeK
 B8eQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGFeWXRTXAPrVfeim3Z/tPjlYsKHFFpfEXqLTTdsU4V2NAPC/m6sMclFL+LsjbqrGeJKvwA+bULu/M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEi14CRgsrKYNoU7z8jkoub1GwcCrIBemyyx1gfSgZ5kCJ5VFrJ
 hn6qblOMrjMLXT+uDQY4+/1tc9HGlObBuVrfs7PxDA0a7QInCC7FId6Jer1pmhZkYOqyHkuSTjc
 O7Ry4yzBO+gGiT6q2u9cQljPSylZdJ7w=
X-Gm-Gg: AZFdTZdFnk2Q1Bv8TBLuq9PndWRFs3Wi2FRmrtu0Zrs129jVOqjvWrpKzu4aTOuWpmL
 gYGYQoLwcKyHMMLPimzhP5G63BrxEJDda08hw3DAMrewcTCURBYx01upFIISOhJ2BsbZDtjqBdC
 zxR+DHglgtERTwT1/21hvlHqwvqkIRZT4MlPFVI4dyNj4Ch6EZHhT1OTTYxEvtmX0uNVkLCST4B
 dr52awPDzHOrLEi1uJWUyPBpFh4kPBX4hneeeDwSKfffOVhG4CnNZDy/R8zQhuciPjmLV1ZVarO
 tcWjEWSfFKEfS9THJnw1yJhvbyOHiHhtIoM4S/jIt5HaAAPBgXEQK4wpz+u+AY33YqP56AZ8UMU
 uFH6DIzyMzuunnRg1zd2KZtFiCMyxROqfcLfQO/86IHjEUROqiioMoVC2IduP+XKvqxde1hi8cC
 8uZjI5PvrKSmtOaLNFD6tNxYUaIcip9sGZ0D2mWVeF8h4I+PYM1eygIzR3sEgxFOzxaiaaGn0LO
 pFDYqUQzmMU
X-Received: by 2002:a05:6512:33cc:b0:5c1:4e90:27d0 with SMTP id
 2adb3069b0e04-5c5161129b8mr1983278e87.66.1797266575474; Mon, 14 Dec 2026
 08:42:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v3-2-27bdb51dc5af@gmail.com>
 <SN7PR12MB8769562AE73A95BB07D48E88F7502@SN7PR12MB8769.namprd12.prod.outlook.com>
In-Reply-To: <SN7PR12MB8769562AE73A95BB07D48E88F7502@SN7PR12MB8769.namprd12.prod.outlook.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 11:42:40 -0500
X-Gm-Features: Aa3M54rxHVhUZwjpKaPNSx6HQ2NioJ4leXp5TCEp9diMQaJrfsCWZSFtwjDjZAQ
Message-ID: <CAEdQ38FexfsNSivZP6PnCVTihnXTdh_T+ORCmECQ6ezYDDipSg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] drm/amdgpu: don't unmap legacy queues through MES
 during reset
To: "Deucher, Alexander" <Alexander.Deucher@amd.com>
Cc: "Koenig, Christian" <Christian.Koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 "Pelloux-Prayer, Pierre-Eric" <Pierre-eric.Pelloux-prayer@amd.com>, "Ma,
 Le" <Le.Ma@amd.com>, 
 "Lazar, Lijo" <Lijo.Lazar@amd.com>, "Xiao, Jack" <Jack.Xiao@amd.com>, 
 "Zhang, Hawking" <Hawking.Zhang@amd.com>, 
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>, 
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Jatin Kataria <jkataria@netflix.com>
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

On Mon, Dec 14, 2026 at 11:05=E2=80=AFAM Deucher, Alexander
<Alexander.Deucher@amd.com> wrote:
> You can drop the enable_mes and check and else clause.  Gfx11 only suppor=
ts MES.  There is no legacy HWS/KIQ support.  Other than that, the patch lo=
oks good to me.

Thanks! I'll send a v4 with this fixed and a couple other fixes for
things the latest Sashiko review noted.
