Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BA3606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l05pa2OY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E35A10F8F2;
	Mon, 14 Dec 2026 17:38:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74D1610F8F5
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:38:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EB86E61892;
 Mon, 14 Dec 2026 17:38:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DA0C1F00936;
 Mon, 14 Dec 2026 17:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797269882;
 bh=30VhCWwzmxDdGr3lAMGUKzYdRZdsfbnJ3ETLBhb/md8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=l05pa2OYOCJD0mJ5cNHSVvoG2Xy4tmWai3Lqvhwye56kgSQKop6o/K6adpUEe5Dtw
 eIPHj8zWUcyuMcixXG7P7ex5SsAOV9wtLbmXHxyTqSxiCcBwVBwawPp3zgUffkmgvz
 NKMNFUS8YgXaMGZ1XEukDwFzm94dTJS7TSZAi88r//9lTujZ+I6tl9hlZM/Qt4Yh0I
 Ji8uWRKU065UILGgKtHImjPyNcC9tKGIxfcqdI3hVbL7JxE9k3If8eNTGrd44jmuJL
 PXlm9qnEFpIH1SgZ/toBLU9DVWc3cSZqE+i5uK0l1UVJly9NBKS4ojGh0tEen9NnON
 gt0dWZ1TFMiww==
Message-ID: <sashiko-outbox-269175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] drm/nouveau/clk: use the current temperature
 when programming a cstate
To: "Gustavo Camillo" <gustavo.c.assis@deverity.com.br>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214044510.30328-3-gustavo.c.assis@deverity.com.br>
References: <20261214044510.30328-1-gustavo.c.assis@deverity.com.br>
 <20261214044510.30328-3-gustavo.c.assis@deverity.com.br>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:38:02 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau/clk: cold temp latch in nvkm_cstate_prog() can
  violate hot limits
--

commit 3be42d5151ea475e296f48c21df65a318b16346f
Author: Gustavo Camillo <gustavo.c.assis@deverity.com.br>

drm/nouveau/clk: use the current temperature when programming a cstate

This commit reads the current thermal sensor temperature into clk->temp in
nvkm_cstate_prog() before selecting the cstate and programming the voltage.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/base.c b/drivers/gpu=
/drm/nouveau/nvkm/subdev/clk/base.c
> index 1cb83edc78dc4..21c832e46e4e3 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/base.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/base.c
> @@ -166,6 +166,23 @@ nvkm_cstate_prog(struct nvkm_clk *clk, struct nvkm_p=
state *pstate, int cstatei)
>  	struct nvkm_cstate *cstate;
>  	int ret;
> =20
> +	/*
> +	 * nvkm_clk_tstate() has no callers, so clk->temp otherwise stays at the
> +	 * init default of 90C.  Vmap entries with temperature terms (e.g. extra
> +	 * voltage below 60C on GK107) are then evaluated for a hot chip, and a
> +	 * cold chip runs below the VBIOS voltage for the chosen cstate.  Use t=
he
> +	 * current sensor reading when programming a cstate.
> +	 */
> +	if (therm) {
> +		int temp =3D nvkm_therm_temp_get(therm);
> +
> +		if (temp >=3D 0 && temp !=3D clk->temp) {
> +			nvkm_debug(subdev, "cstate prog: temperature %d -> %d C\n",
> +				   clk->temp, temp);
> +			clk->temp =3D temp;
> +		}
> +	}
> +
>  	if (!list_empty(&pstate->list)) {
>  		cstate =3D nvkm_cstate_get(clk, pstate, cstatei);
>  		cstate =3D nvkm_cstate_find_best(clk, pstate, cstate);

[Severity: Medium]
Can latching a cold sensor reading into clk->temp here violate
hot-temperature voltage limits once the GPU warms up?

Previously clk->temp stayed at 90 C, so nvkm_cstate_find_best() evaluated
volt->max0_id, max1_id, and max2_id for a hot chip.  Entering a performance
pstate while cool now latches that reading, and nvkm_pstate_work() only
calls nvkm_pstate_prog() when pstate changes.

Because nvkm_volt_map() evaluates signed polynomials in temperature, a stale
cold clk->temp under load can exceed a tighter hot-temperature ceiling or
undervolt GPUs with positive-slope curves when hot.

Should dynamic updates via nvkm_clk_tstate() and re-evaluation in
nvkm_pstate_work() be wired up alongside this change?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214044510.3032=
8-1-gustavo.c.assis@deverity.com.br?part=3D2
