Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D31606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1EWgO2a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13C7B10FAA7;
	Mon, 14 Dec 2026 21:16:10 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA37E10FAA7
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 21:16:03 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a358881793so32874f8f.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797282962; x=1797887762; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gkmlfbaTZpRnz41sHRCqJZFsm/AK5hk/Ef6JO8tsLDQ=;
 b=Y1EWgO2abPpCEtJM8wG9+PKanc1s6kmtN2JQ3LRSKYhOlLDMz++qmgEjJ07LuXyfdK
 0bYaEf1nQacw7UdwxtwWp0ASDHMYKcDfpyrLr0J4UuQHfUnq2uxGVark21SUJeAmnXVI
 i+3fziKHD8oOgG0CZSkOj2BYGlIlaYj6sVZzpd9OjqkckE1vo2wSbf7Pbfc/5Oekp+lk
 Xb6WCb2cW/8/QukP8aVm27Rqyu9GeimIonpQyjJ2UHPEzdJNC4UaDd5bUDBldhqaiZyZ
 xIYT6U8S+/igt/x3kbzrN+WAO7byIv+02V4ijOFn/1zacbnaHwNXwQBP0yiyR+LzrRdR
 DtHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797282962; x=1797887762;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gkmlfbaTZpRnz41sHRCqJZFsm/AK5hk/Ef6JO8tsLDQ=;
 b=2ury+AHDH9RzkcVJe/AUFuV6kae9MSWqg1/h8qxbtSH8/zj5txbatrfAkeSYBK2uYm
 /yQJ2fLwoQC9TWYCYybntejHK/LzU1ar7I7xoBzfTYYxQFlnRPeZU86sRnm29n7oT51I
 SxCnxgM8XKXZGi924b1eWJFbm3ghlsh4z31UlLl+Xf9xfsbmZ0scpImcEFZNw/+elmp7
 9IhczgCUQo9HHjO3opxgi1L3gBt5M/JuulDXBiVW/JSQBFKiiHuZQ1A3Wy/GGISOZREU
 Aiy+5zlUvxAFDFTKXz4/i/O9D2su+oZWyvDdOVWjNBj+MahpqJ8NfsbCch6mYEGIWSU/
 QxAg==
X-Forwarded-Encrypted: i=1;
 AL+hErHsC6634RUu5XWG49ABALRzaMc5aRA1d4V5xpocxEp0VtlBy0FJV2ZXcuLqLHic/SCoWDRGK49fvZM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEbi1StxUlCq3O447Fzz6unbK0YVYPHevxQxCAWjyzOUHSYOQ94
 lCaZCfYta06538Ip2EMCcL8x4ff3V628suxqviIioMiZLQLpshapnfM=
X-Gm-Gg: AZFdTZfDwQDZX24LmC3iZxw7tIU8mOceM9SChN+BIXhNbPc86hoEHtUzfllDPw58gLE
 oDNYzPWxD66LhvggIJPBmPxHf4FBeHlVIljHLgAL2fnNuDYog5122jrVmfYGZ5HtP9WXqf7l4u5
 l79dtembB+TNjbd1OYv9CIFXP2hq27GLvd/xfAcKXs6Z7X1ieuUfh56gggLmPRLX+XqXOz3K6+V
 C8BK4wB43vkr4EvzuyLrUxPHlZURtrrhWgrgEtU+ghHnp7oDSpNQ4RBPBrDx4OThjdElwD4WBfZ
 Mb4fcj72pxnyt8oD1M4FrsTHYm7pk/C96KbH1xJ7MzP3eSBCSc1Ycl4PvUOb/lhMIan+5bRJleq
 2r7QBwA27MChbaBIa+B2EtHe2dfU8Ec/9OKgDYO1kMOMbOrVAizGuua52tDjSU9QM0Oa0U+lTZN
 QlIMpBcu2dVd0dK/LZILqAohPAMj6TwUHkhOCjtQnhDp+ercDkgkR/o6rFaKpMrafpbyrZwExiI
 UJp7HfpXRzZefZKaVhvZEX3NcN7gw6DA9NpdxAVDfi5NhSELaoUR9i2cgaR4LJ7v5CCDFrW52xC
 2X2cH40WzoQCCN5lDe7lZit9Ic7ReeaoeUE9bmbsxI2ymywOqxarX4Bb1+EGD9SBcPkB2w==
X-Received: by 2002:a05:6000:1a86:b0:4a5:2e5b:51c2 with SMTP id
 ffacd0b85a97d-4e4e51b23c5mr14062135f8f.29.1797282961897; 
 Mon, 14 Dec 2026 13:16:01 -0800 (PST)
Received: from gm-5411 ([94.32.51.130]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e903dea1e9sm435956f8f.21.2026.12.14.13.16.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 13:16:01 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: sashiko-bot@kernel.org
Cc: conor+dt@kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, gianfranco.mariotti94@gmail.com,
 robh@kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 1/2] dt-bindings: display: bridge: Add Rockchip RK628
 video interface bridge
Date: Mon, 14 Dec 2026 22:15:56 +0100
Message-ID: <20261214211556.148770-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-269283@kernel.org>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
 <20261214183334.133780-2-gianfranco.mariotti94@gmail.com>
 <sashiko-outbox-269283@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:44:40PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does 8-lane GVI on port@1 conflict with Channel A (TX0..TX4) and port@2?
>
> port@1 is described as the 5 pairs of Channel A, so 5..8 GVI lanes spill
> into Channel B (TX5..TX9).  Since dependencies does not forbid port@2 when
> port@1 uses more than 4 data lanes, the schema accepts a device tree that
> assigns 8 lanes on port@1 and 4 on port@2, double-allocating Channel B.
>
> In addition, video-interfaces.yaml uses 0-based data-lanes indices when no
> dedicated clock lane is present, so enforcing minimum: 1 imposes 1-based
> numbering on clockless GVI without documenting the mapping to TX0..TX9.

8-lane GVI indeed uses both TX channels, so port@2 cannot be used when
port@1 has more than 4 lanes. I'll add that constraint and clarify the
lane numbering in v3.

> [Severity: Medium]
> Can a device tree attach a MIPI DSI panel or downstream DSI bridge when
> additionalProperties: false forbids DSI child nodes and subnodes?
>
> mipi_dsi_host_register() enumerates DSI peripherals from child nodes with
> reg under host->dev->of_node.  Without referencing dsi-controller.yaml (with
> unevaluatedProperties: false) or defining DSI host subnodes, any DT
> attaching a DSI panel or bridge fails dtbs_check.
>
> Exposing both DSI0 (port@1) and DSI1 (port@2) on one flat bridge node also
> cannot disambiguate which host a panel@0 child or
> of_find_mipi_dsi_host_by_node() lookup targets.
>
> Adding dsi-controller.yaml at the root later would also conflict with its
> ^dsi(@.*)?$ nodename pattern against bridge@50 and bridge@51, so defining
> separate DSI host subnodes up front avoids a future DT ABI break.

That's a fair point on DSI child nodes when there are two DSI hosts
(DSI0 and DSI1). Before changing the binding structure for v3 (e.g.
adding dsi subnodes vs. dropping DSI from the port descriptions until
DSI support is actually added), I'll wait to see what the DT maintainers
prefer.

Best regards,
Gianfranco
