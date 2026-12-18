Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B4B606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCiMHjgt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E70FD113B8D;
	Fri, 18 Dec 2026 23:29:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AC75113B8D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:29:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7B35B61C91;
 Fri, 18 Dec 2026 23:29:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D494B1F000DA;
 Fri, 18 Dec 2026 23:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636573;
 bh=c022L06p5+lWFglA0ldJ7CorTTnip/k3dAh80B2WHlU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZCiMHjgtc6RLrhnuVz6MsQIEQUjcymIjg4Jndf1+Ygx1x61wJeyevYSCTCOW8Wr1Z
 GvHsl23MupBpGip6N1DD16Tw4yJX1cdJPgWTQOhsKhJgFF9jurvynjifPVDocLMib8
 wR+M02wg7ViWGEusNoubCbGc10DYlKlgkTmDYUYMyNxJmuGyJ+K1sY6SqqZHgyzc4+
 9WI1kZeTLWEZpkXR/hB95Y+5nxII5/9K0E6iibcZ/Hch51J1WCtE9crkprd2M0N9LE
 fAb61+rSRN4+xh4gLnmtet8pF82x+5zcg74baqllvAZblg4oyLG2l4+gSv/FclxZui
 2WoqkH4vnXEkQ==
Message-ID: <sashiko-outbox-278786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 14/70] pmdomain: core: don't translate a dropped
 vote to the parent
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-14-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-14-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:29:32 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] pmdomain: unratelimited dev_err() spam on pstate 0 without OPP
  table
- [Medium] pmdomain: pstate 0 OPP lookup skips disabled OPPs and
  validation checks
- [Medium] pmdomain: pstate 0 triggers global opp_table_lock and O(N)
  table walk
--

commit b767798a8c864a1f335c57543b0fead3836d8306
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: core: don't translate a dropped vote to the parent

This commit short-circuits genpd_xlate_performance_state() to return 0
when pstate is 0 and no level-0 OPP is found on the subdomain.

> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 9c362b4faa430..0545d5c68e1d1 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -453,6 +453,15 @@ static int genpd_xlate_performance_state(struct gene=
ric_pm_domain *genpd,
>  	if (!parent->set_performance_state)
>  		return pstate;
> =20
> +	/* Without an OPP at level 0, state 0 is no vote on the parent either */
> +	if (!pstate) {
> +		struct dev_pm_opp *opp __free(put_opp) =3D
> +			dev_pm_opp_find_level_exact(&genpd->dev, 0);
> +
> +		if (IS_ERR(opp))
> +			return 0;
> +	}
> +
>  	return dev_pm_opp_xlate_performance_state(genpd->opp_table,
>  						  parent->opp_table,
>  						  pstate);

[Severity: High]
Will this flood dmesg with unratelimited dev_err() messages on subdomains
that have no OPP table?

Pass-through subdomains without set_performance_state, such as Qualcomm
GDSCs under rpmhpd, never register an OPP table on &genpd->dev and leave
genpd->opp_table NULL.

When a consumer drops its vote via genpd_runtime_suspend() ->
genpd_drop_performance_state(), dev_pm_opp_find_level_exact() reaches
_find_key(), which logs "OPP table not found (-ENODEV)" via dev_err() on
every drop.

Handling if (!pstate) return 0 after the opp_list scan in
dev_pm_opp_xlate_performance_state() (where commit a5663c9b1e31 ("opp:
Allow opp-level to be set to 0") removed the !pstate check) would fix the
OPP core contract directly and keep the !src_table fast path intact.

[Severity: Medium]
Can returning 0 on IS_ERR(opp) here silently drop parent votes for an
unavailable level-0 OPP?

dev_pm_opp_find_level_exact() filters on temp_opp->available =3D=3D true and
returns -ERANGE when a level-0 OPP is marked unavailable, whereas
dev_pm_opp_xlate_performance_state() matches opp->level regardless of
opp->available.

Short-circuiting here also skips the is_genpd, lazy_linking_pending()
(-EBUSY), and required_opp_tables checks in
dev_pm_opp_xlate_performance_state().

With CONFIG_PM_OPP disabled, dev_pm_opp_find_level_exact() returns
ERR_PTR(-EOPNOTSUPP), so pstate 0 now returns 0 while non-zero states
still return -EOPNOTSUPP.

[Severity: Medium]
Does calling dev_pm_opp_find_level_exact(&genpd->dev, 0) on every drop to
pstate 0 introduce global lock contention on runtime PM suspend paths?

Previously genpd_xlate_performance_state() used the cached
genpd->opp_table directly, returning locklessly when NULL.  Now
_find_opp_table() takes the global opp_table_lock and walks all
opp_tables, acquiring each opp_table->lock along the way.

On pass-through subdomains with genpd->opp_table =3D=3D NULL, every
genpd_runtime_suspend() -> genpd_drop_performance_state() now scans all
OPP tables in the system and contends with concurrent cpufreq or devfreq
transitions.  When a level-0 OPP exists, this also scans opp_list twice.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D14
