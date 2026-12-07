Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB218606A687
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPUkWaf7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 134A910F1CE;
	Mon,  7 Dec 2026 15:36:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 857FD10F1CE
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 15:36:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7E47761DC9;
 Mon,  7 Dec 2026 15:36:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ED661F00936;
 Mon,  7 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796657791;
 bh=kQiSZOp5v2EviKMuONX52ND+MDcmEplPqFdmbAjknPw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=EPUkWaf7zs1dK9Vss25zNTCJG4ews1/8Xp27++zpBCNPqwYqkfk6+MMKh5e+rrZyi
 GuI7XiXx0UrtYhrZXAg+9mlGxiiNJucYtSDDefEmZ8SDH7k1dOuzW/YU8jZRb68cFn
 TlsFjQ66vh4v9p3o1qlfvJrvEJ9izuJ/QAiuXMv+zjW6xMb414f3hrLpbMaZtD6mGF
 2UfbIEHNEY4smIxbwLLnLbeJzBOb2gt1p/hB4VUgIZQFu+3Flw45keHULSwIxBJLHz
 kMnlJ1r/3CsE6HHXANzkwY89tZ7FSGK/8XMSdT/9RzHVGDaRYRpAWqr5xqhB6UG3hI
 0q4PyB0rexLuA==
Date: Mon, 7 Dec 2026 09:36:02 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Sowjanya Komatineni <skomatineni@nvidia.com>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-tegra@vger.kernel.org, Jonathan Hunter <jonathanh@nvidia.com>,
 linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 1/7] dt-bindings: display: tegra: Remove Tegra30
 fallback
Message-ID: <179665776230.448199.7285469555425837401.robh@kernel.org>
References: <20261125112613.237333-1-clamor95@gmail.com>
 <20261125112613.237333-2-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261125112613.237333-2-clamor95@gmail.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 13:26:07 +0200, Svyatoslav Ryhel wrote:
> After further investigation, I have found that Tegra30 requires a slightly
> different programming model than Tegra20—principally, the maximum VI clock
> differs by nearly a factor of two. Additionally, Tegra30 does not require
> the APB_MISC workaround.
> 
> Therefore, remove the fallback compatible and add a dedicated compatible
> for Tegra30 VI.
> 
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  .../devicetree/bindings/display/tegra/nvidia,tegra20-vi.yaml | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

