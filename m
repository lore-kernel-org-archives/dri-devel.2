Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD7B606A32F
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbPfH+PE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42FCD10F6E0;
	Mon, 14 Dec 2026 15:30:02 +0000 (UTC)
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com
 [209.85.160.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E951710F750
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:29:55 +0000 (UTC)
Received: by mail-oa1-f41.google.com with SMTP id
 586e51a60fabf-4a7d3b51156so203871fac.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262195; cv=none;
 d=google.com; s=arc-20260327;
 b=qXggjGuMOhrH/FpSATolzvX7PZHUEHyMmm/8fMdfoyXPrV+DORjR/DKU/H5TfJwnQa
 /aHVgPzIhxJVu4P4Hmdw7uaiApHUoi7Kj5Z3FjqVxzp1TEnL22Po0fR4A8yDjIS5nB5t
 KwsWwwjSTA1q5chpcC+3dYScYLPCqEjtQpsQIZ1xbjmD8IWvTmjMpoX6V21h8CsxKRhU
 9PjOwF6V36eEaEZhqpmmB/ysUtWvdUXb5oxTKm24gx+yW4YPKRb13YOnsebPnvfbYWsd
 mju0bxrAYwyREPU50lo8s/u2MV9WUHtLrtlG2+iVmPkJn1taa1c+XkBKtT1YIfPGiFNs
 wIyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=JuA/LdemjKB5oNco209sbhtGIrXKPO1QFRo656iTilA=;
 fh=q86yOwOE/QTxhdYQrR3jJCOF3bOxQ30GJXc8we3a/50=;
 b=sOS1gB1abuaW8ozIQ0gGkHYfM3rZqcyuTR/b+unTJm8oOGdBIo/0hDHGhcMPX0KSiT
 9QBT82Xl4X6zVJNZl5Q4Hhqyh7oidLXlJCJ09Hn9F/2COL3jNVqKW+ie5Rzx1Coub5DO
 CyItf5cg1rw12GI+NrDFgoRhiW21CjH6ud1c86T0YXzDwShgThqynTMs1tHmBOrvHo9W
 fI2qX48GZaAj/C7HCWn5b8jgkU6980PE+BUnhFzsxhDOXzmxvTqqjB80CugUsbKxa6wj
 Fqr13TFgsaaNzo+iFIMGSA3f8DN1gLv84nWGAQtScNEjIyp7WYNQrO1hAJk35CghcqnU
 frqg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797262195; x=1797866995; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JuA/LdemjKB5oNco209sbhtGIrXKPO1QFRo656iTilA=;
 b=YbPfH+PEVdm5qFRkW0AoVhBuKUgKac4aIU6iXnJNDOnG+Jke+mrsEnTrEVZiRPj1gY
 jRpAIti9GiSRhT05NfahbMbeBoVhxvEFkYQWZiZZTX8v/EaPpB41hH4cvwjoFPQu6HK6
 Hh5UOsVsws6iTCT+GQ3I58rtlb+NdQYcIpLzIebvhZCBaUX30sjE2pyLPEZG/lEh/vgq
 vyMzWoFRdd0J/ixlzYpdZknjNcb6NLNpHfWjhHCzU8rl08s9NbQWiIKkzA1jp95ztLCk
 i/Ab2p08nRO7jOfFp5E5eN+S856LBES61Za+m9J+8KoVgUjiNZ4EfRLEJEjB8sCw1ry4
 3qKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797262195; x=1797866995;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JuA/LdemjKB5oNco209sbhtGIrXKPO1QFRo656iTilA=;
 b=kZZp0pBw/tzMmj1s1EtSq1F6dMZ8y3h3jU9hNq1xBAUg+VRH5rqvQnvz1ojTvKf7mH
 Ln6PZe2R8HirMNu16YIVNOOeahLVmeVrVOH0LQQA5kmR6tCbsXWZu9sd+B7sFVHsI41d
 fmhoLRAWn7EURafNY2Zwoa6Qd58gNpOgPGA8iOR+QHoHZi6MbXZAelboewUNjPbKM43z
 VnkWi8juzj8F0/laF87mirDLHf6qpHDaaaj8uX8CKdQPJ/VH5hi03yCwUjz0kWTxtCrV
 ZIx6LuAUfQgTps5Xs10/w3DWjKEQraAXkIcRt1+6eZIEtR86yeJMEyJHcX/svALvE/f0
 C+9A==
X-Forwarded-Encrypted: i=1;
 AL+hErEnDmFiASeKiSdGqz/h9R1IAXp4fKGDK8H5slyCbOyNxIDyyGbnEPGsZrsHK2nyP7oL1nQtuJY++5o=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9kM7CwvueSiZyyhnWEWaityD4375aNoRyNuPWYAb/8mP3cu7Ko
 TVao9hXZ9z+tQ3gfSn8zpATh0biWl/nVTXjgg/WyFAhRyUyeDTuhK29G/uD8wFdAY4L8xNeQHLP
 ilmWw7zb0kLgG32A4RLGtHBhxkCYq5RQ=
X-Gm-Gg: AZFdTZdTEdjkFJ2dJw+44ninY72Byt66UFT9Cgzfb2WK1sWbqavDfIIUUgf9R+MZ2bc
 7BPkNa88U2K1T8RDCPvDMzYrOVO5X0VBf2kCqh/+gdp6pLmxsax1tBi/QjmTe1Cy7zp2tUIi/kz
 PjRs0oiADznNJVTl1tw8p8mEl7fex+doOH+AEFTiA6v0brgWVQr/3yitWQ0dwhbz7S4j6NDHAli
 KQ1JBKFUxilO1fUXJ2ocrxi1n7OKlXhas5JC9/OjXkmcKct0bHS/yPUhzA7yLAzU7Ygr/Pu0Hph
 MJKULZaGRO8EQxXcKtC6UPudYJWYz/cTtrUsh1cjr7qZODqBFjfV/vwuJiNihnFnkKy8djKqGab
 3bl8OEhkvJ4b8eEPb3AhB7fyj7xveDc9luiV4flvENEBLH7kjGYcrIEvkXcKrX4lQlCeTXSu53G
 rRLiodRwLjMUO0jA1rMnt8GpFE4O+4YlZ5jChlnbUHUMKpyCBUTpafCyPwOVmRvvnze4mmmwdhZ
 ylVYtyQ
X-Received: by 2002:a05:6820:339a:20b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71c52a935a1mr11541652eaf.2.1797262194788; Mon, 14 Dec 2026
 07:29:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261024162109.307247-1-dev@deq.rocks>
In-Reply-To: <20261024162109.307247-1-dev@deq.rocks>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 14 Dec 2026 10:29:43 -0500
X-Gm-Features: Aa3M54o9xIS2dxlG-EWF3LcQt2XmkbUO-hedgZP8jeGntLYms_Ci2foNFlW81sI
Message-ID: <CADnq5_OYBi0=9oFG2Z8Sgrw8Q6FDtvTmAYEbckKANNZdqgBGsA@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/pm: use the VBIOS trained UCLK levels on the
 MacBookPro16, 1
To: Andre Eikmeyer <dev@deq.rocks>
Cc: amd-gfx@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Acked and applied.  Thanks.

Alex

On Sat, Oct 24, 2026 at 12:29=E2=80=AFPM Andre Eikmeyer <dev@deq.rocks> wro=
te:
>
> The Radeon Pro 5300M and 5500M of the MacBookPro16,1 (Navi 14 boards
> 1002:7340/106b:0210 and 1002:7340/106b:020f) stop answering SMU messages
> as soon as UCLK switches into its third level. This happens at boot or
> at the latest under dGPU load and ends in a CPU CATERR that resets the
> machine.
>
> Apple's VBIOS trains the UMC p-state sets at 95, 496, 598 and 736 MHz
> (umc_info v3.3), but its pptable lists 95, 496, 736 and 750 MHz. Level 2
> then runs 736 MHz on a set trained at 598 MHz.
>
> Take the UCLK levels of these boards from umc_info.
>
> Tested on three MacBookPro16,1, two with the 5500M and one with the 5300M=
.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c   | 56 +++++++++++++++++++
>  1 file changed, 56 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c b/drivers/gp=
u/drm/amd/pm/swsmu/smu11/navi10_ppt.c
> index 2d0508861..63b773252 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c
> @@ -470,6 +470,60 @@ static int navi10_store_powerplay_table(struct smu_c=
ontext *smu)
>         return 0;
>  }
>
> +static bool navi14_needs_trained_uclk(struct amdgpu_device *adev)
> +{
> +       struct pci_dev *pdev =3D adev->pdev;
> +
> +       return pdev->vendor =3D=3D PCI_VENDOR_ID_ATI &&
> +               pdev->device =3D=3D 0x7340 &&
> +               pdev->subsystem_vendor =3D=3D PCI_VENDOR_ID_APPLE &&
> +               (pdev->subsystem_device =3D=3D 0x020f ||
> +                pdev->subsystem_device =3D=3D 0x0210);
> +}
> +
> +/*
> + * The pptable of these boards lists other UCLK levels than the VBIOS tr=
ained
> + * the UMC p-state sets at, and the SMU hangs switching into such a leve=
l.
> + */
> +static void navi14_use_trained_uclk_levels(struct smu_context *smu)
> +{
> +       struct amdgpu_device *adev =3D smu->adev;
> +       PPTable_t *pptable =3D smu->smu_table.driver_pptable;
> +       struct atom_umc_info_v3_3 *umc_info;
> +       uint16_t trained[NUM_UCLK_DPM_LEVELS];
> +       uint16_t size;
> +       uint8_t frev, crev;
> +       int index, i;
> +
> +       if (!navi14_needs_trained_uclk(adev) ||
> +           pptable->DpmDescriptor[PPCLK_UCLK].NumDiscreteLevels !=3D NUM=
_UCLK_DPM_LEVELS)
> +               return;
> +
> +       index =3D get_index_into_master_table(atom_master_list_of_data_ta=
bles_v2_1,
> +                                           umc_info);
> +       if (amdgpu_atombios_get_data_table(adev, index, &size, &frev, &cr=
ev,
> +                                          (uint8_t **)&umc_info) ||
> +           frev !=3D 3 || crev !=3D 3 || size < sizeof(*umc_info))
> +               return;
> +
> +       for (i =3D 0; i < NUM_UCLK_DPM_LEVELS; i++) {
> +               trained[i] =3D le32_to_cpu(umc_info->pstate_uclk_10khz[MA=
X_UCLK_DPM_LEVEL - i]) / 100;
> +               if (!trained[i] || (i && trained[i] <=3D trained[i - 1]))
> +                       return;
> +       }
> +
> +       for (i =3D 0; i < NUM_UCLK_DPM_LEVELS; i++) {
> +               if (pptable->FreqTableUclk[i] =3D=3D trained[i])
> +                       continue;
> +               dev_info(adev->dev, "UCLK level %d: %u MHz -> %u MHz, as =
trained by the VBIOS\n",
> +                        i, pptable->FreqTableUclk[i], trained[i]);
> +               pptable->FreqTableUclk[i] =3D trained[i];
> +       }
> +
> +       pptable->DcModeMaxFreq[PPCLK_UCLK] =3D min(pptable->DcModeMaxFreq=
[PPCLK_UCLK],
> +                                                trained[MAX_UCLK_DPM_LEV=
EL]);
> +}
> +
>  static int navi10_setup_pptable(struct smu_context *smu)
>  {
>         int ret =3D 0;
> @@ -482,6 +536,8 @@ static int navi10_setup_pptable(struct smu_context *s=
mu)
>         if (ret)
>                 return ret;
>
> +       navi14_use_trained_uclk_levels(smu);
> +
>         ret =3D navi10_append_powerplay_table(smu);
>         if (ret)
>                 return ret;
>
> base-commit: 77f548b127c6de34ce271fa09ba270cb1ef9f2da
> --
> 2.56.0
>
