Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 033A8606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 08:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZFSTwfZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6202A10E027;
	Fri,  1 Jan 2027 08:26:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF2C910E027
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 08:26:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E5B02600ED;
 Fri,  1 Jan 2027 08:26:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F81C1F000CA;
 Fri,  1 Jan 2027 08:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798791969;
 bh=CmnTuc8/+woP2Y4KNhaceg5pPeuiGduvpdiBj8EgENc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DZFSTwfZLGyVzg+V3eyXJd+FADx4uoe8KsZ+ay83shi1eIcZ19JCR+qCQboDUjPzU
 OQp6HK/vSatWJSEXZfXNgjiXOL0Zg6FloOh8gH7FzaTaNtuMeL7Ff/oYMrMaWdDZL3
 gD3OeOjD5oFNrWG6XqGc/t0ju8lA8VfQjF4JgfX2mpNHkOupTEHxBq6FxqVk4xT+gW
 tFZ4oGXM0q/Awc5BZOBJRffU1ocZnpzl9XIH4UKTa4FjFDaxNddJo6Ww3kyHrxIeQU
 QBaFrV0t8h66Su+duSzmCZbRk0eU/wVce6Ec9KCksEh9ZlkrXO7HXfaz9ylTL6cYb5
 XLofyz4wOTaHA==
Message-ID: <sashiko-outbox-294576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/tegra: dpaux: stop probe on runtime resume failure
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org
In-Reply-To: <20270101074555.132-3-liu1298662399@gmail.com>
References: <20270101074555.132-1-liu1298662399@gmail.com>
 <20270101074555.132-3-liu1298662399@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 08:26:09 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/tegra: dpaux: missed err_pm_put conversion leaks PM ref
  on probe failure
--

commit e053a7077dcaa93593866701dc7a432f35ae81ee
Author: Jiawen Liu <liu1298662399@gmail.com>

drm/tegra: dpaux: stop probe on runtime resume failure

This commit checks the return value of pm_runtime_resume_and_get() in
tegra_dpaux_probe() and splits the error teardown into err_pm_put and
err_pm_disable so a failed resume skips pm_runtime_put_sync().

> diff --git a/drivers/gpu/drm/tegra/dpaux.c b/drivers/gpu/drm/tegra/dpaux.c
> index 6050850ca9f20..ab6dd510bc356 100644
> --- a/drivers/gpu/drm/tegra/dpaux.c
> +++ b/drivers/gpu/drm/tegra/dpaux.c

[ ... ]

> @@ -572,8 +574,9 @@ static int tegra_dpaux_probe(struct platform_device *=
pdev)
> =20
>  	return 0;
> =20
> -err_pm_disable:
> +err_pm_put:
>  	pm_runtime_put_sync(&pdev->dev);
> +err_pm_disable:
>  	pm_runtime_disable(&pdev->dev);
>  	return err;
>  }

[Severity: Medium]
Does splitting err_pm_disable here leave the
devm_of_dp_aux_populate_ep_devices() error path leaking the runtime PM
reference?

drivers/gpu/drm/tegra/dpaux.c:tegra_dpaux_probe() {
    ...
	err =3D devm_of_dp_aux_populate_ep_devices(&dpaux->aux);
	if (err < 0) {
		dev_err(dpaux->dev, "failed to populate AUX bus: %d\n", err);
		goto err_pm_disable;
	}
    ...
}

When devm_of_dp_aux_populate_ep_devices() fails, jumping to err_pm_disable
skips pm_runtime_put_sync(), so tegra_dpaux_suspend() never runs and the
clocks stay enabled.  device_unbind_cleanup() -> pm_runtime_reinit() then
forces RPM_SUSPENDED without resetting usage_count, leaking the PM ref.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074555.132-=
1-liu1298662399@gmail.com?part=3D2
