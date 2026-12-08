Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5397606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wVOMpwCZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECEC310FAC7;
	Tue,  8 Dec 2026 13:59:57 +0000 (UTC)
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8239210FAC7
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 13:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de; 
 s=gloria202408;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:
 References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
 bh=5ZTqpyp51C6StdQ5suKO/EYoZtMvO8jJlQ052Xo+2P0=; b=wVOMpwCZtVzoyYxMuCZ5IHe3yB
 EIZXdjy6fB7byyZJcm3UmMiHc8LmVKcmh+J3sb2ca6TgxE7mb6jM1YreMFFRD33/M5O7nN+e6sa/0
 MeZHQ3VH0YVip4eMihFFl5ci9DWinwKw8D3WTaBT6W2DASA5tR1jqR1NV0ZZb5wvFb6ZHk7yJ4qRC
 PoIJjj8zpO5cEAzQrhq5W6VcyrymvLCgEK2AEfntildqedh+lyeVBY1P1LFE8D4m2rZ5N3DoLvd3U
 1SttbE/MyFfb63N9FRy/qqlif48DllBwg02OHFn6LPTQyp2g7Vz1ACt8KW7HHwJUUjKvVwqgV5+43
 /HDS9hhw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: tomeu@tomeuvizoso.net, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, robin.murphy@arm.com,
 p.zabel@pengutronix.de, ogabbay@kernel.org, zhangqing@rock-chips.com,
 Jiaxing Hu <gahing@gahingwoo.com>
Cc: ddrake@baylibre.com, royalnet026@gmail.com, sidong.yang@furiosa.ai,
 ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com,
 sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com,
 shawn.lin@rock-chips.com, finley.xiao@rock-chips.com,
 diederik@cknow-tech.com, alchark@flipper.net, leonard@lausen.nl,
 vlwwwwww@gmail.com, jeff.hugo@oss.qualcomm.com,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 iommu@lists.linux.dev, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v18 3/8] dt-bindings: iommu: rockchip: describe the RK3576
 NPU MMU
Date: Tue, 08 Dec 2026 14:59:25 +0100
Message-ID: <aR3EEzopQRWU_vwFSHrqIg@sntech.de>
In-Reply-To: <f44a5cb03bf1ac543d35ff30a8411d1ee95525c3.1795478392.git.gahing@gahingwoo.com>
References: <cover.1795478392.git.gahing@gahingwoo.com>
 <f44a5cb03bf1ac543d35ff30a8411d1ee95525c3.1795478392.git.gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Dienstag, 24. November 2026, 01:01:38 Mitteleurop=C3=A4ische Normalzeit =
schrieb Jiaxing Hu:
> The RK3576 NPU IOMMU is compatible with rk3568-iommu but needs four
> clocks: aclk, iface and the two CBUF clocks. Without any one of them the
> IOMMU reset fails and the NPU does not probe.
>=20
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> ---
>  .../bindings/iommu/rockchip,iommu.yaml        | 26 +++++++++++++++++++
>  1 file changed, 26 insertions(+)

I think you might want to send this separately to the iommu maintainers,
because I don't think they'll find this one patch easily in the big series.


Heiko


