Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48CF606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Xi5WXJ6U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FD3F10E3ED;
	Tue, 22 Dec 2026 16:21:38 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CEC1210E3ED
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:21:31 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso630700f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797956490; x=1798561290;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zit0dFd0cvuPtndiNXcR5QNh/ry57lt4URg0/41gzaQ=;
 b=Xi5WXJ6U9Syg8IPlQEprNiAL8vzNgcyHYNOilZmzXBACnvhm8EK7P+OwD5I1Xx5zew
 x4so7NgQdVPGw9ZnIcg4jKrVYtrbQE6lk9ChTRT+LJKuCJB91T+9rl6Wrqkp1nG8sUeT
 07JbL6QTrqgoyqghAMFUQZoGvCDIWwMnbVmojUkRrH7deaTp0ezc3srKY85AUzaqVx75
 LmDbLVPXwm9qT1nYpf612umrpq+/AzVo6S/3pdAqQI2vR6L8Wq+p0tDwkW6Td0SUvY88
 5rdfaB7gIAKmgeXpUm6Isdb3K+IArvo6WRaTbYJB4IVYFuSPXWUnF6cqPeT27tSH4sK3
 FQ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797956490; x=1798561290;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zit0dFd0cvuPtndiNXcR5QNh/ry57lt4URg0/41gzaQ=;
 b=AhY8Kx+uHw937mm5/dlFC6NjMxdUTzwIIfwfbwjaeAJ2UO3C4GcfYZXHnx+TkobbX3
 /wFENz5qnZQRi/GnAT5kYv+w9z0iwGN3bZ/l1mmDI5rZsny69126088PvSctByFDDaPf
 H1AMCSvLKSqWsn5G7ywMcP+rZzs8UY/Fn5r2XzPjw5he53YQS96LlXm1nRr1cnKTdbJ/
 0CrU8WPXwTxQCKLJhI5CsMZbCiPfgXe7h2cR4ewWU+HwZ2dJB6cqMrfs8RUrh9qODCO6
 yrtgBVAOS9KkhOj/WdkLbIzL1qTO37432J6wFGW7g0d3GrrEcf7NO95021MBpb2D8gim
 DKmg==
X-Forwarded-Encrypted: i=1;
 AL+hErH1TZScIWiUfB2nJcoPwnoLQEoAtxF5JIMFPT+cJ3ZnVaUoQ4JYA/MqP/Xl4dW3L0VR/AOH3Eh18HU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGwMA6e7FhSft88SCXym3/o/AgPvHhVTCOcQNp6KhdQLzyMoCLN
 zBFW94l32WhMuTXBNQ9Z7cLWTCfUnZU5cE9Ay/G50eZE1sYTqi4bWCQ=
X-Gm-Gg: AZFdTZcYVR2hMbnoZhQhnBDPicEPLLXWoHJYs8ZdXfYlrLwgicnDhTt1E7vPDCX/7kw
 0/E+1Kw2YIkQDaLmsyvMTBIVhEaQrYMBc5xuX8soWHxRgkBQ7uXsssQm5JBcbzHdjwFwoGqixNl
 wivrQCRT4tAemCSBFKoyyP0Y61pjG8KgW+dO42FiEKjivqR8uUOcOHePKtZ4sUjvPRPeVMKywku
 K22tuZheXHr34Y98TZVFozujB7QetXoHH+OkRNWs4rNY5boYE/xR9osZilnZhka9r4iYuHEBig3
 Cf5TFl0jCFAioSHQ9xqpmg2dWF6mmDvE0ixghMxRg/YqY1lzEkRfopk4Wpn9Gdrojw0gO3DWqk+
 1tG51RDFaAVm248F0bf/UY6LFOhUaIVocfpSezyyvrXUQAJFeY2lQ8GaWuddkSvvWUGjAMvoC6D
 dRyNr5rYzeZUEMGHhO9UT6NLiWw0sZ93DZ1oHk0YLOJEv6w6dyJ1Tmpyt7gtZqnCLAdT8Gcul6+
 yLel84rstoX1cUGMpfUQout6TOyDAPknjvEYh/hiJXpEZoJzAtcX1QgbCZhvGnsk4oHpL1PGiSa
 D+EqZkxq/J+fUli/WOt7sFOzw8/vqM4QHhQ2Y01QFhyNdIXKCFaD22j6QOtM8wG6+FE+wKtg3YR
 vPS5EiU3O6g==
X-Received: by 2002:a05:6000:2dc7:b0:4a7:35af:c83c with SMTP id
 ffacd0b85a97d-4f00dc04f6fmr5165557f8f.43.1797956489679; 
 Tue, 22 Dec 2026 08:21:29 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4a5a.dip0.t-ipconnect.de. [91.43.74.90])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ddb8cb2sm378852f8f.28.2026.12.22.08.21.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 08:21:29 -0800 (PST)
Message-ID: <c74d0ad7-3be8-4612-948f-305afc1337af@googlemail.com>
Date: Tue, 22 Dec 2026 17:21:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] drm/ast: Fix the DVO and RAMDAC enable writes in POST
Content-Language: de-DE
To: =?UTF-8?B?VHJ1bmcgTMOq?= <8@tle.id.au>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Jocelyn Falempe <jfalempe@redhat.com>, Dave Airlie <airlied@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261222133045.18532-1-8@tle.id.au>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261222133045.18532-1-8@tle.id.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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

Am 22.12.2026 um 14:30 schrieb Trung LÃª:
> Commit a9fb41b5def8 ("drm/ast: Clear preserved bits from register output
> value") made __ast_write8_i_masked() clear the bits of the output value
> that are within preserve_mask. Before it, the value was OR-ed into the
> register as a whole, and seven callers depend on that: their value lies
> within the mask they pass, so they have not changed the register since.
> 
> - VGACRA3 is written with a mask of 0xcf and a value of 0x80 to enable
>    the DVO, in ast_2000_post(), ast_2100_post(), ast_2300_post(),
>    ast_2500_post() and ast_init_dvo(). Bit 7, the DVO enable, keeps its
>    old value.
> - VGACRB6 is written with a mask of 0xff to enable the RAMDAC, in
>    ast_2000_set_def_ext_reg() and ast_2300_set_def_ext_reg(). The mask
>    preserves all of the register.
> 
> Pass masks that do not cover the bits to set. For VGACRA3 this is 0x4f,
> which sets bit 7 and clears bits 5 and 4 as the code did before, and as
> xf86-video-ast does with the same mask and value ("enable DVO,
> single-edge"). For VGACRB6 it is the inverse of the value.
> 
> The writes are part of POST. The driver runs it at probe if VGA is not
> enabled, at every probe of an AST2600 with ASTDP, and at every resume.
> Nothing else in the driver sets the DVO enable, so a SIL164 transmitter,
> or a DP501 with embedded firmware, is expected to get no signal after
> POST. ast_2000_post() and ast_2100_post() can only reach the write at
> resume: the chips they serve only detect a SIL164 when POST is not
> needed at probe.
> 
> Tested on a Raptor Blackbird (AST2500, configured from the device
> tree). VGA was disabled and the bits were cleared before loading the
> driver, to make it run POST, and the registers were read back after it
> had set a mode:
> 
>                           VGACRA3   VGACRB6 & 0x24
>    v7.4                     0x08         0x00
>    v7.4 with this patch     0x88         0x24
> 
> With __ast_write8_i_masked() as it was before a9fb41b5def8, VGACRA3 is
> 0x88 as well.
> 
> This covers ast_2500_post() and ast_2300_set_def_ext_reg(); the other
> five writes are changed in the same way and are not tested. The
> Blackbird's transmitter is an IT66121, for which the driver does not
> enable the DVO, so the VGACRA3 values are from a driver changed to
> select AST_TX_SIL164 for the test. The VGACRB6 values need no such
> change. The effect on a display has not been observed: no machine with
> a SIL164 was available.
> 
> Fixes: a9fb41b5def8 ("drm/ast: Clear preserved bits from register output value")
> Cc: <stable@vger.kernel.org> # v6.12+
> Signed-off-by: Trung Lê <8@tle.id.au>
> ---
>   drivers/gpu/drm/ast/ast_2000.c  | 4 ++--
>   drivers/gpu/drm/ast/ast_2100.c  | 2 +-
>   drivers/gpu/drm/ast/ast_2300.c  | 4 ++--
>   drivers/gpu/drm/ast/ast_2500.c  | 2 +-
>   drivers/gpu/drm/ast/ast_dp501.c | 2 +-
>   5 files changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpu/drm/ast/ast_2000.c b/drivers/gpu/drm/ast/ast_2000.c
> index 4cf951b3533d..9ba7a26c94ed 100644
> --- a/drivers/gpu/drm/ast/ast_2000.c
> +++ b/drivers/gpu/drm/ast/ast_2000.c
> @@ -65,7 +65,7 @@ void ast_2000_set_def_ext_reg(struct ast_device *ast)
>   
>   	/* Enable RAMDAC for A1 */
>   	reg = 0x04;
> -	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, 0xff, reg);
> +	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, (u8)~reg, reg);
>   }
>   
>   static const struct ast_dramstruct ast2000_dram_table_data[] = {
> @@ -139,7 +139,7 @@ int ast_2000_post(struct ast_device *ast)
>   	} else {
>   		if (ast->tx_chip == AST_TX_SIL164) {
>   			/* Enable DVO */
> -			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
> +			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
>   		}
>   	}
>   
> diff --git a/drivers/gpu/drm/ast/ast_2100.c b/drivers/gpu/drm/ast/ast_2100.c
> index 5cf8ad9c3446..6c73aecdc541 100644
> --- a/drivers/gpu/drm/ast/ast_2100.c
> +++ b/drivers/gpu/drm/ast/ast_2100.c
> @@ -385,7 +385,7 @@ int ast_2100_post(struct ast_device *ast)
>   	} else {
>   		if (ast->tx_chip == AST_TX_SIL164) {
>   			/* Enable DVO */
> -			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
> +			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
>   		}
>   	}
>   
> diff --git a/drivers/gpu/drm/ast/ast_2300.c b/drivers/gpu/drm/ast/ast_2300.c
> index cbeac6990c27..1fcfd5be5ad9 100644
> --- a/drivers/gpu/drm/ast/ast_2300.c
> +++ b/drivers/gpu/drm/ast/ast_2300.c
> @@ -69,7 +69,7 @@ void ast_2300_set_def_ext_reg(struct ast_device *ast)
>   	/* Enable RAMDAC for A1 */
>   	reg = 0x04;
>   	reg |= 0x20;
> -	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, 0xff, reg);
> +	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, (u8)~reg, reg);
>   }
>   
>   /* AST 2300 DRAM settings */
> @@ -1320,7 +1320,7 @@ int ast_2300_post(struct ast_device *ast)
>   	} else {
>   		if (ast->tx_chip == AST_TX_SIL164) {
>   			/* Enable DVO */
> -			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
> +			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
>   		}
>   	}
>   
> diff --git a/drivers/gpu/drm/ast/ast_2500.c b/drivers/gpu/drm/ast/ast_2500.c
> index 03a67ec9684b..bafa31c0960d 100644
> --- a/drivers/gpu/drm/ast/ast_2500.c
> +++ b/drivers/gpu/drm/ast/ast_2500.c
> @@ -566,7 +566,7 @@ int ast_2500_post(struct ast_device *ast)
>   	} else {
>   		if (ast->tx_chip == AST_TX_SIL164) {
>   			/* Enable DVO */
> -			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
> +			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
>   		}
>   	}
>   
> diff --git a/drivers/gpu/drm/ast/ast_dp501.c b/drivers/gpu/drm/ast/ast_dp501.c
> index 6d6ccfad1415..beb373c3e13a 100644
> --- a/drivers/gpu/drm/ast/ast_dp501.c
> +++ b/drivers/gpu/drm/ast/ast_dp501.c
> @@ -408,7 +408,7 @@ static bool ast_init_dvo(struct ast_device *ast)
>   	ast_moutdwm(ast, AST_REG_SCU02C, scu02c);
>   
>   	/* Init VGA DVO Settings */
> -	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
> +	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
>   	return true;
>   }
>   
> 
> base-commit: 56077dbc85d0f998062d59b2ae44ca01bcfbe7d4


I applied the patch on top of 7.4, built and boot-tested it, and I did not find any regressions on my system (2-socket 
Ivy Bridge Xeon E5-2697v2 server, Asus Z9PE-D16 server mainboard with an onboard ASpeed AST2300 VGA chip with 16MB VRAM 
and Asus ASMB6 BMC).

Working fine.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


[    0.000000] Linux version 7.4.0+ (root@linus.localdomain) (gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for 
Debian) 2.44) #1 SMP PREEMPT_DYNAMIC Tue Dec 22 16:39:29 CET 2026
[    0.000000] Command line: BOOT_IMAGE=/boot/vmlinuz-7.4.0+ root=UUID=3842ebdd-e37f-4e4e-afd4-d7eb79b41984 ro quiet 
intel_iommu=on iommu=pt vfio-pci.ids=10de:1201,10de:0e0c

...

[   86.016072] ast 0000:0a:00.0: vgaarb: deactivate vga console
[   86.017656] ast 0000:0a:00.0: Using P2A bridge for configuration
[   86.017659] ast 0000:0a:00.0: AST 2300 detected
[   86.017721] ast 0000:0a:00.0: [drm] Using analog VGA
[   86.018017] ast 0000:0a:00.0: [drm] Registered 1 planes with drm panic
[   86.030368] [drm] Initialized ast 0.1.0 for 0000:0a:00.0 on minor 0
[   86.195022] fbcon: astdrmfb (fb0) is primary device
[   86.290785] ast 0000:0a:00.0: [drm] fb0: astdrmfb frame buffer device



Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
