Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7206606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUXfbLgK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16E591120AE;
	Wed,  9 Dec 2026 09:30:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 851EA1120AE
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:30:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 955EB62117;
 Wed,  9 Dec 2026 09:30:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C7751F0092B;
 Wed,  9 Dec 2026 09:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796808611;
 bh=U66vRqVm9oAZjdV1Az7zSw1NLkcPnopifH+ZKl7uA0Q=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=iUXfbLgKIL6Slysg7e0XexUmbij/HfmcZTpuO6G+YNviIHYpR0vPPZlGcIsHgjUfb
 kV0A1SjCXD9QwGaVE92lyg59oPOZ4U/Ir+HhhsciFqgzDr6xV4PjAkmTnxVV//Obte
 aR8olBhUD64vhGjuNCDDSilPU0Pc48nZx5Bk8lH2lISEUWGTDI3azzu/G8a7cMPg2s
 BMCmxZpjSxY9zZKkFi0FceiwyUMDndjoraRnWbWEh9Nagl76b3HM+pCjRBkK/Ogks/
 cPODP4MTksWR62w3rSoUto1ixfS+XnW4p5w+JgXQo3YEc0f8qlCSqDnfawmowPkSpC
 mgJmEhUPsD1kA==
Date: Wed, 9 Dec 2026 10:30:07 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Luka Panio <lukapanio@gmail.com>
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, 
 pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev, mitltlatltl@gmail.com, 
 andreas@kemnade.info, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use
 standard led-max-microamp
Message-ID: <20261209-stalwart-flashy-rottweiler-11be2c@quoll>
References: <20261205005118.884885-1-lukapanio@gmail.com>
 <20261205005118.884885-2-lukapanio@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205005118.884885-2-lukapanio@gmail.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 01:51:13AM +0100, Luka Panio wrote:
> Replace awinic,iled-max-microamp with generic led-max-microamp.
> awinic,iled-max-microamp is kep as deprecated for existing device trees.

typo: kept

Also, please explain why, e.g. you unify it with other bindings or
future bindings.

Best regards,
Krzysztof

