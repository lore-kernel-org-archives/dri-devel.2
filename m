Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E53606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDpb/7Ms
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0879510ECD7;
	Tue, 15 Dec 2026 16:20:28 +0000 (UTC)
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com
 [209.85.210.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E5A710ECE3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 16:20:22 +0000 (UTC)
Received: by mail-pf1-f177.google.com with SMTP id
 d2e1a72fcca58-8ed2acd86b0so22839b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:20:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797351622; cv=none;
 d=google.com; s=arc-20260327;
 b=jcDGHPMfEXCA0IlLJF/Kv19iF4EgPeBlMPEACqVIdOHTQfUO0LiU2fpBqm4qCsvJLx
 ouJLobm2ZKGolVc/SUVjff2LMAkDmTNEsVFC3nixf9ZnfeXA4hdkmzKgjC8FfjDFBwkZ
 nZ7HJxY8dcwJ+3NpqPKX0ViwLX13+MiLiqD5CeR89vbdW9pVo5oCvjv1+9DHfwxDm1aj
 t1caTB9TVh2fAU6DMXd/STDs6uLS9QmZ6KEaFWS9Euz2BX1tA9pwjNNnh5lVVsdcgxkU
 ij+0II/N78A2bkEpqlted5eQgZSQ4g+T9/R/OZEGQZ5S5f6ZAvALfP7rE7xEykdHc1Dd
 2YCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=kSoN1SZgmyyMAYckvf5vyfFnjZPMcX5GE8QonztojgM=;
 fh=QUEYxrNbODh6zeRDKYgaqm29ErNcE+mvv3o14lIelWA=;
 b=NK7RLoWpgrKBQHmcyEbI2Wi7GRzudGc25pQKKFTVXvHAc0nYM8gA2xPQoluEpCKkri
 ZCnxrpmLX0j2iazCT5JmdIARpwDqyb/MBIsVnss60JmUyVOx1OvJeVYpyXvpX/auiR//
 18Qz889MrNBUUxYOL7bIWMkqV/T/l+2rGVOH6AbocflqXCCBukcCEU2oQx1e8B3KlLNb
 vXPIvFskvD0+JTx9PEVNcGzWjnXnjXYHm4YU/f5nMvR7KGNewQq8Cv/O7RcZnHXELPH3
 MUUawyFqDEIN5NCzuAPQSqC+LHhc9Dd2htVc0DdZGU1An0GoL/Uo4bZuCBfR19Qsxkko
 PM3A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797351622; x=1797956422; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kSoN1SZgmyyMAYckvf5vyfFnjZPMcX5GE8QonztojgM=;
 b=oDpb/7MszMwt/kXkNYhTTrRzoOCXSE+gm4zRda8LLwOD1jwBEot0a15ceYO5W4WLZB
 3npr+m+AX+5iyW/MeaxNQA0PFHPqhy1FRbbtPVYd/qBCyQ4woUeVPglA/vmgiZMZo4fZ
 fqusGC0YwLzHV8i3+8tX1ivQpyo2Ycsd1M4c3LioZZjgb/vCBY1El0tPhP9mGc8EtBWP
 OKKD2E8+voIvzlHFOw5P3h018Ta1cNB4DZFbFVpjYQD1yc1sCN9wo4i5MMrwRqBeUEMa
 LBuJQd1TaT52xjL0zHvPMxb+wTGhLkIMKWmUD7guFjR0jMJevBbMP96EauwpaaemkZtE
 2BDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797351622; x=1797956422;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kSoN1SZgmyyMAYckvf5vyfFnjZPMcX5GE8QonztojgM=;
 b=Vr2+4FDJn1xxnOd/jm9bGD6UhVGkEbgdH34MgLuv33gZanIfJ9C/UXfMy/yuALsO1K
 RQZW0LTyV/5w2oYVWyI3ZHzkoMtqmmSP2Ap9A2WfTlRH4bS0MdzpnOCGSSjH5nmqb5r0
 gsq5bbsi4wHbC/8GF0yzeTWVhT7nNqH+8Qv9JOrfC9vJ9OBldDCSqpJqxb/A6XegGkyh
 HdSN18KguEVgwBBT03z400lVVPZ25tRzrjORwRv8+3voXuJfEQIzadJvpmqWDAutngBg
 HLCy0a6LtzUAEA7kCL2AmpntQF3HS2WvJFQOliiyjOUvqY9KCB3mvpnOZTJZJE5u6A5K
 +I1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGi7emBoXTEqpQJCtoiQZ0XBUNBk1mS1GOV2zFLQj3v2O78S5n9yYqCFzMWuMjKue6olt7I4hBWGAM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEGTZl2hLOeVdXZpm8RfPPha1qulosOlvrypDjMW1OXIujxIxnV
 FmjKfzpwOoIuMDpa95hZ9oE0NActiWy3HiWDpyl4IjM+3wQt/XVx0W20Q/hrvr5JwjMgzi7UvSn
 VzqyR6WGtwScFSNkKZuY3j9UklO6nkyg=
X-Gm-Gg: AZFdTZfrkriL2P+hLd/ucY+8Cvy9ErD1nMfRbnIJlGdXNlpg7qaFPEgnD/ta87uzCtM
 6vsKwdBO2VieliywkrNXEXbLQHCRT6oRQFTSqLlAInQ39o72UUzOIpsKwS0nyN47Gegdk6d2hZg
 m5hMi3QtBydFcz2HduYkE1UvqCoJSSx1wMMQAPfjWI/g6w9Eh4vvJH9VTMcA5iWxMUPTsyxdjKx
 wG/P2xzeamD/COPtxc8cvhEH32gs+N8TiWprkALHGNtS2EOmbf4SOeFk50PX9z68NWYn0p7onRi
 5uxbRPvdMlOlh/bqFJCeKhw5HRT5/QUCFk0WzZh0Q0MjWYz3EyqIlY0JCDRxopBRObQJcPz344w
 kcSZhPwnBvwHW56ygxnkLrTmJFD0PuJgLyzKJTO5Bl0L+u9vgBgwHWjDYJkkglghiJqVOiMZ012
 Yc15ycHFK49E2uBA==
X-Received: by 2002:a17:90b:4b85:b0:3ab:a188:b898 with SMTP id
 98e67ed59e1d1-3b945eead11mr15952a91.2.1797351621551; Tue, 15 Dec 2026
 08:20:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
 <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com>
 <CACu1E7Gz5S1wF=S-75iqkwDToYjJq4q4hNknVOhC8Dmb3oSotQ@mail.gmail.com>
 <589d8791-4e48-4299-a9ad-0f16d7b5c867@oss.qualcomm.com>
In-Reply-To: <589d8791-4e48-4299-a9ad-0f16d7b5c867@oss.qualcomm.com>
From: Connor Abbott <cwabbott0@gmail.com>
Date: Tue, 15 Dec 2026 11:20:10 -0500
X-Gm-Features: Aa3M54oTDrBhTtbV07uKtxE2qAe26lMEDkeXRoCr_-uOFTXZXnakW7AR923SgN4
Message-ID: <CACu1E7Esd8fXv9dXCwEwPPGOVc19bSt2sweOVkKM3eDb_pjdgg@mail.gmail.com>
Subject: Re: [PATCH v2] drm/msm/a6xx: Create preemption counter record
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sharat Masetty <smasetty@codeaurora.org>,
 Antonino Maniscalco <antomani103@gmail.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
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

On Tue, Dec 15, 2026 at 11:01=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/15/26 4:52 PM, Connor Abbott wrote:
> > On Tue, Dec 15, 2026 at 4:02=E2=80=AFAM Konrad Dybcio
> > <konrad.dybcio@oss.qualcomm.com> wrote:
> >>
> >> On 12/10/26 3:58 PM, Connor Abbott wrote:
> >>> When we initially brought up preemption, we thought we could skip thi=
s
> >>> because we disabled save/restore of performance counters. However it
> >>> turns out that the counter record is also used to save/restore
> >>> RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Cre=
ate
> >>> the extra preemption record and set its address in CP_SET_PSEUDO_REG.
> >>> This fixes save/restore of RBBM_PIPESTAT_* on preemption.
> >>>
> >>> Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx tar=
gets")
> >>> Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> >>> ---
> >>
> >> [...]
> >>
> >>>       ptr =3D msm_gem_kernel_new(gpu->dev,
> >>> -             PREEMPT_RECORD_SIZE(adreno_gpu),
> >>> +             PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_=
SIZE,
> >>
> >> can/should this be a separate buffer?
> >>
> >> Konrad
> >
> > It could, but I don't see why. We have to create and destroy it at the
> > same time, and it needs the same flags, so it would be more code for
> > no benefit.
>
> Non-trivial sizes bring about non-trivial bugs.. Hopefully LLMs can
> watch our hands there.
>
> I don't _really_ mind either way
>
> Konrad

More buffers also bring more potential bugs, since there are new
failure cases when only one allocation fails, more places we need to
free it, etc. In this case it's simpler just creating one buffer.

Connor
