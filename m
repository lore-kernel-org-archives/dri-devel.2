Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C84606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 04:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZVVoyWo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B985710EDFD;
	Mon,  7 Dec 2026 04:15:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D21D010EDFD
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 04:15:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 89C2942A7F;
 Mon,  7 Dec 2026 04:15:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A882E1F00A07;
 Mon,  7 Dec 2026 04:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796616939;
 bh=ZNYtCLrXKC8vbOAMtBT/Wj0WiN7JMIh1XXG4z1TyvCc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=DZVVoyWoIdaI1pNVGBUIUplh4ovb8VSUhF/IWo28wr3QY8YYB0Kx/AKone2swf3En
 iqiTTb+7Kfmur864h+ZY0PYH3HxarfUzNeMLIwptw4NC/b76qshsQed8X5KEZaHt4o
 swhbAT7/9wqPsO2Bbw5CIFBmZJ+7CFC3rbA8wVDq/DhS0NBoKJxQwyE1uulYJJ6jjz
 WHc/ULO2NlKUdv650q1fSWXFYkEaC3TIS5M1kau/C5dzdZLnfCOrmoawxyKftGHYVd
 IGM6kigfoUw6lgH+P0lgWnmrxNVTYYOWuWC/CkPRqMhw3PR+x2tyU7YfuWx/cpG6Qh
 BICYd1evV721Q==
Date: Mon, 7 Dec 2026 05:15:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Adil =?utf-8?Q?H=C3=BCsrev?= Tepe <tadilhusrev@gmail.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Michael McAllister <me@michaelmcallister.org>, 
 phone-devel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: display: panel: novatek,nt36672a:
 Add NT36525 CSOT panel
Message-ID: <20261207-purring-inscrutable-guillemot-ffdcfa@quoll>
References: <20261205-nt36525-v5-0-8c3f07ee3311@gmail.com>
 <20261205-nt36525-v5-1-8c3f07ee3311@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261205-nt36525-v5-1-8c3f07ee3311@gmail.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 06:20:43AM +0300, Adil H=C3=BCsrev Tepe wrote:
> The Samsung Galaxy XCover5 (SM-G525F) has a 720x1480 video mode DSI panel
> made by CSOT that is built around the Novatek NT36525. It is a single
> link panel with the same three supplies as the NT36672A panel described
> here, so add it to this binding. Its reset line is active low.
>=20
> The panel has no OF graph connection: it is only a child node of the DSI
> host, whose binding does not require an output port. So "port" is not
> required for this panel. The requirement is kept for the existing
> NT36672A panel so that its schema does not change.
>=20
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>
> ---
> Changes in v5:
> - drop the new file novatek,nt36525.yaml and add the panel to

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

