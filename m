Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888D5606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeCs6AsO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3F6D1121A5;
	Wed,  9 Dec 2026 11:03:39 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC0EA1121A4
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 11:03:33 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so5729285e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 03:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796814212; x=1797419012; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TX10bxNM8F+7gLZ27VVmimpVo4hX5w+rZc9AVC6qc9E=;
 b=BeCs6AsO+sEwgEhcnby0r1RppfzaQwDf95ymVEvbcJ81FM6pofQU0O+I73FdFrfcPy
 N26cR8iPCuXg7/JtSsP8Dt5Y5mJ+i8bwAeUmQewx8mQ1ApGBBHMQdfW5XlT0Gqm34/NY
 D2miw6AOTaSI2Dyqu6ndimdDJB100Mdt81Gm3DUBGA1zCV5hDeQv316CryQnkLCbo3NO
 BO0kBKol3OK8aowua1M2eRsUPAGelQiXKgP96jnqEcbWcIsHkxwHuNq1L6AYF1j9MVLP
 PByyu2yXaRR8SwirOrpWPeuBpU5ZuQ6/2R7YSEXWW4IIWD5deDtmfO2a6iXCry5InnoC
 MVew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796814212; x=1797419012;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TX10bxNM8F+7gLZ27VVmimpVo4hX5w+rZc9AVC6qc9E=;
 b=PnvIPP/0ZYtCFDzciv7o3yt+ZCKtpnw57fO8+BM6GrkGMktRs8Yrrs4mvemJUUmLdK
 l0mNiixqqmlF6H/hk3SmMf0FpFrUJ2DEeuC+M+qLB5yuFylcs2sUQb7vAK23gvAJkEaM
 MtpFbrAnLA+ovY1V5Cc9wsE9WY9utQ6Nsrr5wQCZZoP7JbkamtcXixqtTkDSXCcLqHt8
 kpw7MePWmU8E2kZnUQ41Rpq0hyLTK6ks/0S3xhTZC8tdyd0Xy7Wy23PSc3u6zI80ZvpQ
 PgbjF9iebjr8s/TBRcspYdXovWA87PTiRBNeE8N+3L8fQUF7piY0ylsBj2EwfYxCrw5G
 Moqw==
X-Forwarded-Encrypted: i=1;
 AL+hErEuGp1eV68+AMVdV/wSEB7JQdJ3vYoUsu8QxVvtm7BBjCZlwqCxK8RFAfdUDRvDI6EJEztGIp+4riM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9Sz8xQbKaX1WvWAwORsJVO/6uo7AScA3XmwluySMqgoxrJaBH2
 qOgymK4IUh9BAh0KmhN86aLFUtQ197ZDVJ8agtDbE9wqqW39AZgSOrLf
X-Gm-Gg: AZFdTZfMRnXHcUQGhRpPlG9jn9ahy0sB0dbWP7wu3d151fesAfTO1ChMSs2SmrjjS/0
 laNMz26TwebvtqnJBrUD45Vz2nCL6JblJHdB0vpG52Ssma+eZZfx67uaFv2hs99vbHgicPDFmTA
 5sKq7TJJ4Jh6q6R8CC1O1bvcPAm7dY35i2/oa7+D/g1N3dIo+hiSuoOjS0bK11Vo7Imvvd5tN4O
 F1elgHb2XWU7Ujg7nlCaUEbryobqCrH0RWlBvq3xzHPYIvahAXWdPNeoLb9aJVWzahNR10UNUeu
 51T3inXSlOrWh80VCow/rxl0Tz4HfNtmMTYZ6wRb4Q23w/t4ipf1oeSZlFgVEqUC+wjUbzKuQOY
 gmPhvSAEpVQzYwQka/P6rsVns5SJ00bvAYVQffe9NNov0nKweOOwMQq47IUMNS/2q3RHtfmpZm7
 6Rsi1mzxn82wJUNrIWM1c4czpgaz0aC7pa4hGYwrQ4tZAsSaJxlh+Gb4gaZzRMjuba+0k7uida7
 4LTRj4YOC405vnvzf8hfu/l3xn+xrAPiNdS8zD9USZmfJ1Q6Mt0+JHKdYrINIMMwIz6oeRzeET9
 09m/fN5NGEqcLBU4xWXAJ4l9qOGIshsK8dU5Ai/fYqQI/6gUGB3S1o+/ABpi+AnvjK702Tz6zFP
 YUH6y
X-Received: by 2002:a05:600c:4e8b:b0:4bb:a602:6c8b with SMTP id
 5b1f17b1804b1-4bc0ed24c6emr50762985e9.14.1796814211622; 
 Wed, 09 Dec 2026 03:03:31 -0800 (PST)
Received: from [192.168.1.42] (115.red-2-136-224.staticip.rima-tde.net.
 [2.136.224.115]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11da44e0sm28183435e9.10.2026.12.09.03.03.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 03:03:31 -0800 (PST)
Message-ID: <22362c7f8f4f62cd927765756d1c7ddb70867648.camel@gmail.com>
Subject: Re: [PATCH v3 1/4] drm/amd/pm: move
 smu8_populate_umdpstate_clocks() up
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: hornejd@etsu.edu, Alex Deucher <alexander.deucher@amd.com>, Kenneth Feng
 <kenneth.feng@amd.com>
Cc: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Lijo Lazar
 <lijo.lazar@amd.com>, 	amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, 	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 12:03:29 +0100
In-Reply-To: <20261205-smu8-overdrive-v3-1-46890aa116e7@etsu.edu>
References: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
 <20261205-smu8-overdrive-v3-1-46890aa116e7@etsu.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

On Sat, 2026-12-05 at 23:52 -0500, Joshua Horne via B4 Relay wrote:
> From: Joshua Horne <hornejd@etsu.edu>
>=20
> The overdrive support added next updates the UMD pstate clocks from a
> new helper placed before smu8_set_power_state_tasks(). Move the
> function
> above it, so that no forward declaration is needed.
>=20
> No functional change.

I would prefer to just add a forward declaration in the patch that will
use this function, in order to avoid the extra churn.

>=20
> Signed-off-by: Joshua Horne <hornejd@etsu.edu>
> ---
> =C2=A0.../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c=C2=A0=C2=A0=C2=A0 |=
 24 +++++++++++-
> ----------
> =C2=A01 file changed, 12 insertions(+), 12 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> index 5a3f697a37a2..a19f7a258c67 100644
> --- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> +++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> @@ -846,6 +846,18 @@ static int smu8_update_low_mem_pstate(struct
> pp_hwmgr *hwmgr, const void *input)
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> +static void smu8_populate_umdpstate_clocks(struct pp_hwmgr *hwmgr)
> +{
> +	struct phm_clock_voltage_dependency_table *table =3D
> +				hwmgr-
> >dyn_state.vddc_dependency_on_sclk;
> +
> +	hwmgr->pstate_sclk =3D table->entries[0].clk / 100;
> +	hwmgr->pstate_mclk =3D 0;
> +
> +	hwmgr->pstate_sclk_peak =3D table->entries[table->count -
> 1].clk / 100;
> +	hwmgr->pstate_mclk_peak =3D 0;
> +}
> +
> =C2=A0static int smu8_set_power_state_tasks(struct pp_hwmgr *hwmgr, const
> void *input)
> =C2=A0{
> =C2=A0	int ret =3D 0;
> @@ -986,18 +998,6 @@ static void smu8_reset_acp_boot_level(struct
> pp_hwmgr *hwmgr)
> =C2=A0	data->acp_boot_level =3D 0xff;
> =C2=A0}
> =C2=A0
> -static void smu8_populate_umdpstate_clocks(struct pp_hwmgr *hwmgr)
> -{
> -	struct phm_clock_voltage_dependency_table *table =3D
> -				hwmgr-
> >dyn_state.vddc_dependency_on_sclk;
> -
> -	hwmgr->pstate_sclk =3D table->entries[0].clk / 100;
> -	hwmgr->pstate_mclk =3D 0;
> -
> -	hwmgr->pstate_sclk_peak =3D table->entries[table->count -
> 1].clk / 100;
> -	hwmgr->pstate_mclk_peak =3D 0;
> -}
> -
> =C2=A0static int smu8_enable_dpm_tasks(struct pp_hwmgr *hwmgr)
> =C2=A0{
> =C2=A0	smu8_program_voting_clients(hwmgr);
