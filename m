Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3919606A320
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4LzZOKs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1130A10E455;
	Thu, 17 Dec 2026 00:27:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E94B10E455
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:27:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7CFBB60136;
 Thu, 17 Dec 2026 00:27:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0061F0156F;
 Thu, 17 Dec 2026 00:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797467223;
 bh=Z1qL9Vqgc+5UB5o9vbQvODuOQq+pfNGZP6uElkdkVZ8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=a4LzZOKsRyY70+t61zysIHL1lHbNO88XocgcWnMxS4Juzn/QBFyE6z7B0vXf7BhDH
 Xl8cCReDGHcumdxGzgfv2G1hHfKMi208raaAGM35yIARUmvsaPRV76fNbQB0vY2Sp+
 iRcWwnJPcuryctnMFqo0hKdmbmhENx3b5q4U1zTweNUy/4s67sGoAxP9LxZl3RBMoX
 ApvbuK/QBopGs54orpQtFr2tZ+NrXPXP/0Vgr5JG95Yb6mfValYBRSGT5o8JT86fL4
 womcwJm3p9TEbyuDVMQg6USn1/ddRBHZxk/qVMABEeY1d3qg7Au9U+atIFJ8vKukcy
 8YxA7LVRkAmuQ==
Date: Thu, 17 Dec 2026 00:26:55 +0000
From: Conor Dooley <conor@kernel.org>
To: Olivier MOYSAN <olivier.moysan@foss.st.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
 Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>,
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v2 01/11] dt-bindings: iio: adc: add stm32mp2 mdf filter
Message-ID: <20261217-slip-perplexed-232c0536bfcd@spud>
References: <20261118-upstream_mdf_v2-v2-0-7939d3c3720a@foss.st.com>
 <20261118-upstream_mdf_v2-v2-1-7939d3c3720a@foss.st.com>
 <20261123-barbecue-trickily-4ae8d9f01b3d@spud>
 <a11d734e-3c08-405b-86ac-96cc10bd6a34@foss.st.com>
 <20261203-acuteness-front-db9dccc3746e@spud>
 <6c9a9a78-efb2-462d-83ac-459335fab323@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="gPFBeCAOvFBCo++2"
Content-Disposition: inline
In-Reply-To: <6c9a9a78-efb2-462d-83ac-459335fab323@foss.st.com>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--gPFBeCAOvFBCo++2
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 05:27:34PM +0100, Olivier MOYSAN wrote:

> > > > > +patternProperties:
> > > > > +  "^sitf@[0-9]+$":
> > > > > +    type: object
> > > > > +    description: |
> > > > > +      Serial interface configuration, managed by the MDF core. P=
in control
> > > > > +      states for the serial interface pins belong to the MDF par=
ent node.
> > > > > +
> > > > > +    properties:
> > > > > +      reg:
> > > > > +        description: Specify the SITF serial interface instance
> > > > > +        maxItems: 1
> > > > > +
> > > > > +      clocks:
> > > > > +        description: |
> > > > > +          Serial interface clock (optional depending on interfac=
e mode)
> > > > > +        maxItems: 1
> > > > > +
> > > > > +      st,sitf-mode:
> > > > > +        description: |
> > > > > +          Select serial interface protocol
> > > > > +          - spi: SPI mode
> > > > > +          - lf_spi: low frequency SPI mode for low power applica=
tions
> > > > > +        $ref: /schemas/types.yaml#/definitions/string
> > > > > +        enum:
> > > > > +          - spi
> > > > > +          - lf_spi
> > > > > +
> > > > > +    required:
> > > > > +      - reg
> > > > > +      - st,sitf-mode
> > > > > +
> > > > > +    additionalProperties: false
> > > > > +
> > > > > +  "^filter@[0-9]+$":
> > > > > +    type: object
> > > > > +    description: Digital filter path child node
> > > > > +
> > > > > +    properties:
> > > > > +      compatible:
> > > > > +        enum:
> > > > > +          - st,stm32mp25-mdf-dmic
> > > > > +          - st,stm32mp25-mdf-adc
> > > >=20
> > > > These two compatibles don't represent different hardware, just diff=
erent
> > > > roles from the same hardware, right?
> > > >=20
> > >=20
> > > Yes, both compatibles refer to the same MDF filter hardware. They
> > > distinguish two uses of that filter: IIO data acquisition and digital
> > > microphone audio capture through ASoC framework.
> >=20
> > Different compatibles for the same hardware for different use cases like
> > this is not something we permit. Seems like you should be able to
> > differentiate use case based on whether you have dai or iio properties
> > in the node. The main iio or w/e driver should be able to set the kernel
> > up to deal with whether not the iio or asoc code paths should be taken
> > without probing individual drivers from DT for each node. On top of
> > that, compatibles for channels like this isn't something we want either.
> >=20
>=20
> Ok. The #sound-dai-cells property is mandatory in audio use case, to decl=
are
> the node as a DAI. I think, that this property can be used to discriminate
> between audio and analog UC.
>=20
> > >=20
> > > > > +
> > > > > +      reg:
> > > > > +        description: Specify the MDF filter instance
> > > > > +        maxItems: 1
> >=20
> > I also wonder if this reg property is implemented incorrectly.
> > It feels like this should be size cells of 0, address cells of 1, to
> > match the numbering in the documentation. Binning compatibles for these
> > nodes, and therefore not actually probing a mmio driver based on them,
> > means the driver could translate a 1 into whatever offset that actually
> > represents.
> > It's the same for the SITFs too. Numbers matching the docs are also much
> > more natural for anyone actually implementing something using this
> > binding, rather than having to look at the register map to figure out
> > what the right reg entry is for the setup they have.
> >=20
>=20
> SITFs and filters both use hardware indices from 0 to 7.

You're getting the short post-midnight reply, because I had intervals to
do and ran out of time earlier...

> I wonder how to preserve this numbering without duplicating unit-addresse=
s.
> Would separate sitfs and filters container nodes be acceptable ?
> Or may I keep current binding ?

tbh, I have never tested this, I would have assumed that sift@0 and
fitler@0 were both okay but I guess not.

> Something like:
>     sitf {
>         #address-cells =3D <1>;
>         #size-cells =3D <0>;
>=20
>         sitf0: sitf@0 {
>         }
>     }
>=20
>     filters {
>         #address-cells =3D <1>;
>         #size-cells =3D <0>;
>=20
>         filter0: filter@0 {
>         }
>     }

This looks okay to me.


> > > > > +      st,sitf:
> > > > > +        $ref: /schemas/types.yaml#/definitions/phandle-array
> > > > > +        items:
> > > > > +          - items:
> > > > > +              - description: Phandle of the serial interface con=
nected to the digital filter
> > > > > +              - description: |
> > > > > +                  The phandle's argument selects the bitstream o=
n the falling or rising edge
> > > > > +                  of the serial interface clock:
> > > > > +                  - 0: rising edge
> > > > > +                  - 1: falling edge
> > > > > +                enum: [0, 1]
> > > > > +                default: 0
> > > > > +        description:
> > > > > +          Should be phandle/bitstream pair.
> > > >=20
> > > > Can this ever be more than a single phandle?
> > > >=20
> > >=20
> > > Each MDF filter selects a single bitstream from one serial interface.=
 The
> > > property contains only one phandle plus one argument that selects the=
 rising
> > > or falling clock edge.
> >=20
> > How does this differ from what the channels property is doing? I don't
> > understand what the channel property actually represents, since this
> > seems to be pointing at the mdf input that this filter uses.
> >=20
>=20
> In audio mode, the channel node mainly provides an optional label and
> settling time. I plan to remove the explicit IIO provider/consumer link f=
rom
> the DT. I wonder whether the channel node should also be removed, as its
> purpose may indeed be confusing. For audio, perhaps a default settling ti=
me
> could be hard coded instead.

Could just name the "sitf"* node "channel" instead and import adc.yaml
there directly? Although I note that filter/sitf run 0-9 and channel
runs 0-7. The docs say there are 8 "DFLTx" and "SITFx". What are
filter/sitf 8 and 9?

*or filter node, depends on which this channel actually is - I think
it's the sitf but not entirely sure...

Or the other option is just to import the two properties that you want
(properties can be referenced individually, and I think label is
globally available with just "label: true") without pretending that any
part of this device is actually an adc?

>=20
> > >=20
> > > > > +
> > > > > +      mdf-dai:
> > > > > +        type: object
> > > > > +        description: Audio interface for the MDF filter
> > > > > +
> > > > > +        properties:
> > > > > +          compatible:
> > > > > +            const: st,stm32mp25-mdf-dai
> >=20
> > The "mdf-dai" node doesn't seem like it actually even represents a
> > device and exists just as another convenience for probing a linux drive=
r.
> >=20
>=20
> Yes, the mdf-dai node does not represent a real hardware.
> I will remove the st,stm32mp25-mdf-dai compatible and move audio properti=
es
> (e.g. #sound-dai-cells) and audio graph port to the filter node.
> This should not avoid to preserve the IIO/ASoC driver separation.
>=20
> > > > > +
> > > > > +          "#sound-dai-cells":
> > > > > +            const: 0
> > > > > +
> > > > > +          io-channels:
> > > > > +            description:
> > > > > +              From common IIO binding. Used to pipe external sig=
ma delta
> > > > > +              modulator or internal ADC output to MDF channel.
> >=20
> > Especially if the example is accurate and this just points to its own
> > parent node...
> >=20
>=20
> Currently in audio mode, io-channels property allows the AMDF driver to
> retrieve the filter=E2=80=99s IIO device and its IIO channel. AMDF driver=
 uses the
> IIO consumer APIs to configure the sampling rate, control acquisition and
> set the buffer watermark.
> An IIO device is associated with each filter to share the acquisition
> control between analog and audio use cases. (DMA management ...)
>=20
> I think that an internal IIO mapping could replace the self-referencing
> io-channels property while retaining the existing consumer APIs.

If you can, that would be neat.

Feel free to dump a new dt-binding here as a reply rather than doing a
resubmission if you want feedback on the WIP.

Cheers,
Conor.

--gPFBeCAOvFBCo++2
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayMsTwAKCRB4tDGHoIJi
0snFAP9Mt3hQPe6DjB+knKjDQzMbeztNkg2djl8TbnlFz9xgrwEAyrK541acslaI
G3N9/smZi/x/6Dyg3fxXW0vNgwjFyA8=
=FY8u
-----END PGP SIGNATURE-----

--gPFBeCAOvFBCo++2--
