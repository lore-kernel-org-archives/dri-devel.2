Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C1D606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHpWbB/O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93E32113B8A;
	Fri, 18 Dec 2026 23:28:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 954C1113B8A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:28:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 968AD6132F;
 Fri, 18 Dec 2026 23:28:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68BD61F000D9;
 Fri, 18 Dec 2026 23:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636480;
 bh=XMEBOKJoFErPtaNMnMyN9XZOcAGHzsOC7d2DOaDvJ/4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UHpWbB/OLRqLvtF89fexgQvovQkDTPzoCIXAT9AySoamjTXLM2o03gzdj/CrLKXeN
 JN8wTW1Xb5VM6c+JBmwR7YR0cw2S/ueUzl9Yefs/Ezshj8x58Ifj6rHVxM5gYn7k3n
 XjPJgl3RcvEvU+uu6gtE2Yy9KwtGg8CCBxUKRzo6x0D/E4nTDS8Lup5R025oppeOW5
 IgtBNAYBp6zTEJ+PNFim2pfD9GOeoewwNwDCSFP16JfO0yhEHqROqPJc5OYir4iphf
 805MWa7V/COY/pqhLr4mOO7zZurQZXP2M1fGFfqgByxsouYZrZRyAGDsSZHGUS51rE
 SRG+zT6z1umiQ==
Message-ID: <sashiko-outbox-278784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 48/70] cpufreq: qcom-hw: Add kerneldoc to some
 functions
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-48-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-48-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:27:58 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] cpufreq: qcom-hw: qcom_get_related_cpus() comment misdocuments
  index parameter
- [Low] cpufreq: qcom-hw: qcom_get_related_cpus() uses non-kerneldoc /*
  delimiter
--

commit ce046f0fa55e4f4693f2468ec1955e411413e9e7
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

cpufreq: qcom-hw: Add kerneldoc to some functions

This commit adds kerneldoc comments to several static helper functions
in the Qualcomm hardware cpufreq driver.

> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpu=
freq-hw.c
> index 2f731ec31774d..3f420677f5c2f 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c

[ ... ]

> @@ -302,6 +352,11 @@ static int qcom_cpufreq_hw_read_lut(struct device *c=
pu_dev,
>  	return 0;
>  }
> =20
> +/*
> + * qcom_get_related_cpus - Get mask of CPUs in the same frequency domain

[Severity: Low]
Should this comment start with /** and include parentheses after
qcom_get_related_cpus() like the other kernel-doc blocks in this patch?
With a plain /* opener, kernel-doc and W=3D1 builds silently ignore it
instead of validating the comment.

> + * @index: CPU number
> + * @m:     Returned CPU mask
> + */
>  static void qcom_get_related_cpus(int index, struct cpumask *m)

[Severity: Low]
Isn't @index a frequency domain index rather than a CPU number?
qcom_get_related_cpus() compares index against args.args[0] from each
CPU's qcom,freq-domain property, and qcom_cpufreq_hw_cpu_init() passes
that domain index in.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D48
