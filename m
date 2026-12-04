Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD510606A333
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 22:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgErtc0F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5396610E040;
	Fri,  4 Dec 2026 22:04:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC57310E27E
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 22:04:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A3DF241B3F;
 Fri,  4 Dec 2026 22:04:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 497721F0093B;
 Fri,  4 Dec 2026 22:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796421855;
 bh=cboPnceN9WdlAwnaF7lM6r9Tb3Sm9wrWqaJFq/hV/M4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=JgErtc0FZvEZoEf+YZeUSF6ly17RAYX/aSV6HJ6hmM3FvcHt+BKn5nMgkkv4hdUk5
 g1HNU8hwOoIAhrX1GY9hnSDUm3ZMsuG/qDddNW5nG/c+yDrkCz78HSJFVSGMVC6izy
 QGgLlZp8ks2bY5w1h6yOoHaNsjsOHD49xUpLpw1KB297hHJHJ+NE0HmDLvMQphsL0l
 U8uqFzNoaDjhG+kFAtqJHtQo2DP/W2aJles8Pnholo2wtBphFI3H0wuZWcaZhRfuYq
 2Md1ytbleDSKk7pNhC9u8DJK0knBHX8bFX7uKnA81i4XXfV1G7CTq0WcBnxRojjHAb
 R2wk5uO8BwUnA==
Date: Fri, 4 Dec 2026 16:04:13 -0600
From: Rob Herring <robh@kernel.org>
To: =?iso-8859-1?Q?Ma=EDra?= Canal <mcanal@igalia.com>
Cc: Iago Toral <itoral@igalia.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Melissa Wen <mwen@igalia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Nicolas Saenz Julienne <nsaenz@kernel.org>, kernel-dev@igalia.com,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: gpu: v3d: Require resets for BCM2711
 and BCM2712
Message-ID: <20261204220413.GB1323955-robh@kernel.org>
References: <20261122-v3d-remove-33-41-v1-0-52152b454ad8@igalia.com>
 <20261122-v3d-remove-33-41-v1-1-52152b454ad8@igalia.com>
 <20261204204446.GA1192239-robh@kernel.org>
 <461549ea-5b5b-4333-81e3-e12da8142805@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <461549ea-5b5b-4333-81e3-e12da8142805@igalia.com>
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 06:30:45PM -0300, Maíra Canal wrote:
> Hi Rob,
> 
> On 04/12/26 17:44, Rob Herring wrote:
> > On Sun, Nov 22, 2026 at 12:47:23PM -0300, Maíra Canal wrote:
> > > BCM2711 and BCM2712 reset V3D through the reset controller and have no
> > > bridge registers to fall back on. Make "resets" required for them.
> > > 
> > > BCM7268 and BCM7278 have a register set for bridge resets, so "resets"
> > > remains optional for them.
> > 
> > What does making resets required have to do with removing these 2
> > chips? No need for that to be in this series. Why don't you just remove
> > these 2 chips?
> > 
> 
> This is something I also asked about in the cover letter: is it allowed
> to remove compatibles from bindings? I wasn't sure about this due to
> backward compatibility concerns, so your input would be really valuable.

That's really a question for someone that knows about the state of 
these platforms. If no one is interested in these platforms (not just 
with Linux), then yes.

Also, they can always be added back if someone complains.

Rob
