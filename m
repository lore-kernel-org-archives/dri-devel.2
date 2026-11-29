Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FF8606A323
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 09:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=h28a5dTs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2356310E222;
	Sun, 29 Nov 2026 09:09:19 +0000 (UTC)
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com
 [209.85.222.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F4D410E222
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 09:09:10 +0000 (UTC)
Received: by mail-qk1-f181.google.com with SMTP id
 af79cd13be357-93f2f2edb19so795201185a.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 01:09:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943349; cv=none;
 d=google.com; s=arc-20260327;
 b=Yr6mFgGSfNpLlUJ9UO63DVk4KvoJysDcEwkZQjmD7YUWg8lOgZwaL6B+gbd/2bs0OU
 QHWLMMYA2XjwEIBD3bsci+fL5ENevS2AEq+fk7fm/rdI2J+hqHaEof87bxnbhA9JAGjD
 ERZjbCRQQBjIOFz8Pqeoq8mfgH+Ny8letgCsYh9/ZEK63M386FDYPkvKie8vRSSrXB+r
 eHTwiRO+NOrv8N9QE2Npb2ZU5Qb0grTomnTe8mmJTzo5siIqkW4gBhfCFspmPYHzQv0Z
 wpZlDHUHUI3Rwz3pCOgELDzqmLI/DoKliHcc76J4jzImB/mzOEzsZP3mziVUuPcRCwyi
 akWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
 fh=pycHNigozpLoM8biZXPG1a19zlvTT43OcTL/oN6kF8s=;
 b=cKVllDNE2G6cwDtcPv8uXs2dkqEgRfGhKdSwW7UG7C0u4XurUgT2PMHCr+1+1AG6nN
 a6MovB4lHuIEZ63PZhszFKd3mvBBIyfxSr8rEmsDTz3YKdMNuy18lfVIBvAOdy4OXKfv
 v5JiU3Qq5cmTOlWqAH4Lkx9jU3utpoH0T+Sk9SgfLUVjic7dSJ0mJ/0S1zTcCvQSHDJM
 Vz0+VoiCnKGAczZKDSS+yN+bUAxYZ4rHHvQUs/BvjRFo2oofLp1NN0GFE+pQFCUjGVYx
 ++P88vSkMFx21ufYFZIDyEthx4D0GeUonTnFcO89Ny0/lgKgbPjXWrFc5USlEqNhZ7Gx
 55NQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795943349;
 x=1796548149; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
 b=h28a5dTsGdLqZg/8Qgbn1ZXM24iKhuiSJbibYwBrC9qwQPLPUBP8A33VQee1a0MN74
 o4FUQArCZ2I267/aQO9rJHfvG11MNAHRfGEp/tiy0NgQ9BViumaEtzVWot8rMb2NJVqB
 tguWjuqDU9dFuA8dxbSFsSq/SnXWOOjQqC02d7NLyZp1kEt/kUrHYmAK+W4myzqA0C1t
 4+gPhbFTZLY2sW7F+6tK0/fOrgB8qS5O743J9H5WqrrLsmcHidhkZbxbVNzqlIOBEcHv
 qQG9WR8j7FtNzbFNA05OZ3HLTfWGTZ27gBQrLoLvhGo6DARRWDf9gRkj9V0AipkTiKfa
 8Dvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795943349; x=1796548149;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
 b=itYciwby0o/4mC9t1Q0mAFz5hRpZLPVHicqQW5ovEejiaFRldcWanUcX3ZkmtXuKFH
 l6Heb3EFsxH7JRK1OKE/eNzl4JrXEosszjKW3tzqY+3KUsKWVajaal5lPNU722KtantW
 wfTnKPMn6RK+rXyAh/3Dus6fNyMti+IHErYvMkWnTHyrhZgyF2Nbjm34XNHDZEBSAurJ
 Wn8XC66/ObQbk7rYm4WXoAK+ggIPrjoEiUXTdIUWf8RAf788ozPbfAP+PpO/OK2S1cJA
 FPz3v+O33KnkgiCRpNSyPkFKgEgeSHkZzE7+oJotFK5GJZ2/56nySCUOfu1qKTb3aapG
 mRCA==
X-Forwarded-Encrypted: i=1;
 AL+hErF4HrHZUA7XockTj99LLDcak25olt3TEKxxJRjHiX8XTzylP71ghTiZ0r8lyuDiD5pr9ZDuctd5DlE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8H+bo48xpJAqEHBUVdPQwfbFFZHYKh5FgsW2yNtj4ba6781yBH
 UtStT8oiEpKq1AC+AAlKR1osgBYDsKfkGEJB/UeebGeHxk32p31UKX9G377PQVRJBbBo+r7YBj2
 h/vAGiZC2hYpyh7nEEQCbL4vnHDMJyYxBOdlQLeDUyg==
X-Gm-Gg: AZFdTZcUFV0QNvQkex1+TAdCGjOi78LIgfpXssaPQpQ2Y3KuJzl3sxR0qDYuMv35a5h
 IGN6Cb51UGdYHSOP+7LJ5HnECMTkkiqbnAOlaUAsRWBKB95/gcsJm9i8jGMQfU06VE7qhLj4e5c
 6p7mDFhNV71V6dOTrcpsVFTdhNMfy7uXrTfnu4xdW23RCbAkSETsZmTwTiCy1+aUg7SIO4eRx4e
 YzxADJ4LQUtBnaoThyAgEh0fK/vn7VLrTG+iCbQUITCoSoHTyNNxytckno61DdaTu9fqzQOxbmM
 W7U3KMxq0/6QgYjd6Gh2Ie29bDK6a+Bb/xbmfpa2D7Xb4KA3p1lOfKKytl3AH91u0FB+zhxZgf4
 RsHc+z4UaRQzX9R+kQRrfcSgvey2shYvauejJaaK7SX+78F9K3xrdxaKxNbDUSPo5sBwqLXcbw4
 VRAkAtQ9IvloUCYZevVvw=
X-Received: by 2002:a05:620a:2856:b0:949:873d:3dbf with SMTP id
 af79cd13be357-949bab58cebmr5607247885a.59.1795943349594; Sun, 29 Nov 2026
 01:09:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-3-3ab40aa17157@tomeuvizoso.net>
 <20261026-encouraging-musical-piculet-debfeb@quoll>
In-Reply-To: <20261026-encouraging-musical-piculet-debfeb@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 10:08:57 +0100
X-Gm-Features: Aa3M54p088p2E6A7GgcpyVfXAcHpn3uSf2z8DN35tS-j3XUAwdabl24tI07yYyU
Message-ID: <CAPsqS2Rapsi407Eop8D+SqujFvc=8H1207r_B5=0G8skdMFs8A@mail.gmail.com>
Subject: Re: [PATCH v3 03/16] dt-bindings: remoteproc: k3-dsp: Allow
 referencing the timers' power domains
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>,
 "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>,
 Andrei Aldea <a-aldea@ti.com>, 
 Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>,
 Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 26, 2026 at 8:51=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:28AM +0200, Tomeu Vizoso wrote:
> > A firmware may drive the core's timers, which need their power domains
> > held; the remoteproc driver does not hold them, so let the DSP node
> > reference them for a driver that attaches to the running core to hold.
> >
> > Assisted-by: LLM
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 17 +++++++++=
++++++++
> >  1 file changed, 17 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index d6319c8e96f8..80eaef0a19b8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -76,6 +76,23 @@ properties:
> >  # Optional properties:
> >  # --------------------
> >
> > +  power-domains:
> > +    description: |
> > +      Power domains of the SoC timers the running firmware ticks on an=
d
> > +      times its work out with. The firmware programs these timers itse=
lf
> > +      and makes no power request for them, and the timers' own nodes a=
re
> > +      reserved for it, so nothing else requests their power; a client
> > +      driver of the firmware holds them on while it drives the process=
or.
> > +      The processor's own power is managed through ti,sci-dev-id, not =
here.
> > +    items:
> > +      - description: power domain of the first timer
>
> first timer
>
> > +      - description: power domain of the second timer
>
> second timer
>
> No need to say that power domain is a power domain.
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Thanks, but I decided to have the firmware request the timers via
TI-SCI, so this patch isn't needed and I will be dropping it from v4.

Regards,

Tomeu
