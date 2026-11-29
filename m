Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C02606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 00:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5lMvN1J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08AA910E6E2;
	Sun, 29 Nov 2026 00:39:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74C4010E6E2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 00:39:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2CF59448F5;
 Sun, 29 Nov 2026 00:39:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2BBB1F00898;
 Sun, 29 Nov 2026 00:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795912783;
 bh=jgjn8ChEh8mhWaN8SfLPK2xRerpYCDLvVz4Miwu0rQw=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=P5lMvN1JnMGFvUVCbmYPa1694L32UWKxzmaR9u9lqJ8Uvs5zNOCpG2VirqwyIclpg
 BHo1jK/kE1s+17mEeXcFOcVqcWn4nq9wz1Ywot1Ss1rb+XBADKuhyzFyGAr2wzw1kg
 VUtq91MWqvEb+dsgiziFcsnSae/INbk/4dEjP7rCl6Jz3gEO+Y0wenlDMrLCVaqk6o
 44qjbx7p8bI1KiI+1GiFUzdaTE9IiivGPs/jJk6rXuDQvm6kGq8+9nhNYfl8PBvJAt
 WxZ26g6WeIDqRH5t8Gcvliz6nvpMSvzK0dkjwOVceiDO239s/kTZ6P4tjb2/IkVodz
 hK9pSUXSjEfbQ==
Date: Sun, 29 Nov 2026 00:39:37 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Olivier MOYSAN <olivier.moysan@foss.st.com>
Cc: Conor Dooley <conor@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime Coquelin"
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 "Sumit Semwal" <sumit.semwal@linaro.org>, Christian =?UTF-8?B?S8O2bmln?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, "Arnaud
 Pouliquen" <arnaud.pouliquen@foss.st.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela
 <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Fabrice Gasnier
 <fabrice.gasnier@foss.st.com>, <linux-iio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-sound@vger.kernel.org>
Subject: Re: [PATCH v2 00/11] iio: adc: stm32: add mdf support for stm32mp2
Message-ID: <20261129003937.64371611@jic23-hlaptop>
In-Reply-To: <512e3dd2-183b-4459-9b3e-f29f0b97250f@foss.st.com>
References: <20261118-upstream_mdf_v2-v2-0-7939d3c3720a@foss.st.com>
 <20261119-stick-armored-64cd8e1cea62@spud>
 <512e3dd2-183b-4459-9b3e-f29f0b97250f@foss.st.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 18:11:00 +0100
Olivier MOYSAN <olivier.moysan@foss.st.com> wrote:

> Hi Conor,
> 

Leaving a lot more than I normally would given I don't provide
much insight but want to make sure it is visible for others.

> On 11/19/26 19:37, Conor Dooley wrote:
> > On Wed, Nov 18, 2026 at 04:17:45PM +0100, Olivier Moysan wrote:  
> >> This series adds support for the STM32 Multi-function Digital Filter
> >> (MDF) found on STM32MP2 SoCs. MDF converts bitstreams from external
> >> sigma-delta modulators and PDM microphones into samples for IIO and
> >> ASoC consumers.
> >>
> >> The drivers support direct IIO conversions, cyclic DMA acquisition,
> >> CIC configuration and scaling, synchronized and interleaved filters,
> >> and external timer triggers. An ASoC DAI provides PDM microphone capture.
> >>
> >> This revision addresses the v1 review comments listed below and splits
> >> the driver patch into smaller functional patches for readability.
> >> It retains the existing IIO backend interface for external sigma-delta
> >> modulators, pending agreement on the preferred abstraction.
> >>
> >> These changes do not resolve all v1 review comments. In particular, the
> >> frontend/backend architecture, DT child-node model and complete clock
> >> topology remain open discussion points.
> >>
> >> * Open questions: MDF topology (backend/frontend)
> >>
> >> In Analog Devices use of the IIO backend framework, the AXI ADC is a
> >> hardware backend, while the AD9467 is a hardware frontend. The external
> >> sigma-delta modulator is actually a hardware frontend in the MDF signal
> >> chain. The difference from the AD9467 use case is which driver owns the
> >> aggregate IIO device.  
> > 
> > My red line here, that I probably made pretty clear on v1, is that what
> > is done needs to make sense when the ADC is feeding the MDF, it cannot
> > only work for the data coming in from sd modulators or w/e you connect
> > to the SITFx inputs.
> >   
> 
> I understand your concern. Let me first give some context on the use 
> cases. This series only supports external devices connected to the
> serial interfaces (SITF): PDM microphones, which are the main use case,
> and sigma-delta modulators. Still, I think the MDF centered model 
> (option 1 & 2) makes sense for the internal ADC to MDF path as well.
> Here is how it could look:
> 
> - The ADC becomes a provider for the MDF filter, like an external
>    modulator: it provides its resolution and vref and runs its
>    conversions in MDF mode, while the filter handles decimation,
>    trigger and DMA.
> 
> - The routing is static. On the STM32 ADC, data routing to the MDF is a
>    global setting for the ADC instance, not a per-channel configuration.
>    An ADC instance feeding the MDF is dedicated to this path. It would
>    not be a frontend for some channels and a backend for others at the
>    same time.
> 
> - The binding describes the data source of each filter: could be either
>    a stream on a serial interface (the current st,sitf reference) or the
>    ADC interface (reference to the ADC node). The binding can be
>    completed this way without changing the rest of the model.
> 
> - The same model also covers interleaved groups that mix filters fed by
>    the ADC and filters fed by serial interfaces, as well as the audio
>    use case described below.
> 
> The STM32 ADC driver does not support a backend mode today, but it could
> be added as an exclusive per-instance mode, selected in DT, in which the
> ADC registers an IIO backend instead of an IIO device.
> 
> I agree that the IIO device exposing a given analog signal is not the 
> same when the signal is read directly from the ADC and when it goes 
> through the MDF.
> I think this is consistent with the hardware: these are two distinct 
> acquisition chains, with different configurations. As the routing is 
> fixed in DT, userspace sees only one device for a given channel.
> 
> >> Option 1:
> >> One option would be to generalize the existing backend abstraction to
> >> represent components contributing to an aggregate IIO device,
> >> independently of their position in the signal chain.
> >>
> >> The existing framework appears to provide the required mechanisms. None
> >> of these mechanisms inherently requires the provider to be a hardware backend.
> >> A generic component/provider model would support both topologies without
> >> duplicating interfaces or requiring reciprocal dependencies. The key
> >> point here is to preserve the compatibility of APIs and DT bindings.
> >>
> >> Option 2:
> >> Alternatively, if the backend abstraction should retain its hardware
> >> meaning, we could introduce an explicit frontend-provider abstraction
> >> sharing the existing infrastructure. Frontend operations would cover
> >> analog-side control and conversion parameters.
> >>
> >> Would generalizing the existing abstraction be acceptable, or would a
> >> separate frontend interface built on shared infrastructure be preferred?  
> > 
> > For either of these options, do you envisage the data being retrieved
> > from the mdf sysfs files rather than from the modulator?
> >   
> 
> Yes, in options 1 & 2, the MDF filter registers the IIO device that
> exposes the data. The modulator, or the ADC in the case above, only 
> provides the analog-side information, such as the reference voltage used 
> to compute the scale.
> This would generalize the IIO backend framework, regardless of where the 
> companion component is placed in the chain.
> 
> +---------------------+       +----------------+
> | frontend w/o iio dev| ----> | MDF            |---> IIO dev
> |                     |       |                |
> +---------------------+       +----------------+
> 
> This also resembles the way the acquisition chain is described in the 
> ASoC framework, where the device is not attached to the codec. (see below)
> 
> >>
> >> Option 3:
> >> An aggregate IIO device based on the component framework, as discussed
> >> in previous threads, could also be considered. I currently regard this
> >> as a fallback solution:
> >> https://lore.kernel.org/all/ec411432-4b77-4410-b0aa-b29f73b82c84@foss.st.com/  
> > 
> > You option 2 in the earlier thread had:
> > | 2 - DFSDM managed as a "hardware accelerator"
> > |
> > |
> > |    +-------------+
> > |    | Sysfs       |
> > |    | - Scale     | +---------------+
> > |    | - Raw data  | | IIO char dev  |
> > |    +-------------+ +---------------+
> > |             ^             /\
> > |             |             ||
> > |             |             ||                         Userland
> > |   -----------------------------------------------------------
> > |             |             ||                         IIO fw
> > |             |             ||
> > |             |             ||
> > |   -----------------------------------------------------------
> > |             |             ||
> > |          +--|-------------||--+     +----------------+
> > |          |  |             ||  |     |                | Drivers
> > |          |  |             =======================    |
> > |          |  |                 |     |           ||   |
> > |          |  +-----------------+-----+--+        ||   |
> > |          |          +---------+-----+--+        ||   |
> > |          +----------|---------+     +-----------||---+
> > |                     |                           ||
> > |   -----------------------------------------------------------
> > |                     |                           ||
> > |          +----------|---------+     +-----------||---+
> > |          |                    |     |           ||   | Hardware
> > |          |    sd modulator    |     |  DFSDM    ||   |
> > |      =============================================   |
> > |          |                    |     |                |
> > |          +----------+---------+     +----------------+
> > |                     |
> > |                     |
> > |                    Vref
> > |
> > | The DFSDM is a consumer of the SD modulator.
> > |
> > | In addition to its complexity, the main drawback of this approach is
> > | that it is unsuitable for interleaved mode.
> > 
> > Two mails prior I had theorised a way to deal with the interleaved mode
> > https://lore.kernel.org/all/20261015-attentive-conflict-1a1f538de77d@spud/
> > but I never saw a response from you as to why something like that cannot
> > work. That's twice in that thread you said it was unsuitable without
> > providing the actual explanation for why?
> >   
> 
> Sorry, I did not respond to your proposal directly. Here is the explanation.
> 
> In interleaved mode, filters 0 to N-1 are grouped, and synchronized by 
> filter 0. The samples of all the filters are transferred through the 
> filter 0 DMA request as a single interleaved stream. Filters 1 to N-1 
> have no DMA transfer and no configuration of their own in this mode.
> Interleaved is used in audio (ex stereo) and analog (scan mode) use cases.
> Interleaved mode is needed in following use cases: multichannel audio
> capture (e.g. stereo microphones), and synchronous multichannel
> acquisition of analog sources (scan mode).
> 
> With the MDF as a backend, each modulator would be a frontend 
> registering its own IIO device. I see the following limitations:
> 
> - One hardware buffer, several IIO devices.
>    The interleaved stream is a single DMA buffer carrying samples from
>    N modulators. A backend buffer is attached to a single IIO device.
>    There is currently no way to share one hardware buffer between several
>    frontends, or to demux it into several IIO devices.
>    Jonathan described this as the swdemux/swmux concepts, which do not
>    exist yet:
>    https://lore.kernel.org/all/20261019022510.0d554b39@jic23-hlaptop/
> 
> - Ownership of the interleaved data.
>    With a dedicated cell value (e.g. -1) for the interleaved data, some
>    node has to reference it. If it is one of the modulators, this
>    modulator becomes in practice the aggregate device (or interleaver)
>    It exposes the N channels and needs the scale and supplies of the
>    other modulators.
>    The choice of this modulator is arbitrary and nothing in the hardware
>    reflects it. If it is a dedicated node, it describes a software
>    construct rather than hardware.
> 
> - Shared configuration.
>    Because the configuration is common to the group, writing config
>    (sampling_frequency or oversampling) on one frontend would silently
>    change the other frontends.
> 
> - Frontends unusable on their own.
>    Filters 1 to N-1 have no DMA and no config of their own in this mode,
>    so the frontend IIO devices linked to them could not acquire alone.
>    Acquisition can be started through the filter 0 only.
>    The current driver avoids this by only exposing the group, through
>    filter 0.
> 
> None of these points is impossible to solve in principle, but they
> require new IIO infrastructure (cross-device buffer demux, coordinated
> buffer enable, arbitration of shared attributes).
> 
> 
> * Audio use case
> 
> Audio is currently the main use case for the MDF.
> The audio chain is modeled as follows in ASoC framework:
> 
> Digital Audio Interface link
> +------------------------------------------------------+
> | +--------------------+       +----------------+      |
> | | DMIC               | ----> | MDF            | -----|--> audio device
> | | (Audio codec)      |       | (CPU DAI)      |      |
> | +--------------------+       +----------------+      |
> +------------------------------------------------------+
> 
> - The sources are PDM microphones. They are handled on the ASoC side
>    (e.g. the generic dmic codec). They have no IIO representation.
> 
> - ALSA expects interleaved PCM frames for multichannel capture. An
>    N-channel capture is exposed as a single audio device fed by the
>    interleaved filter group, whereas N independent mono captures are
>    exposed as N separate audio devices.
> 
> - The data goes to the ASoC DAI through an ASoC callback, not to IIO
>    userspace.
> 
> So for audio, the interleaved stream is the data itself, not an
> optimisation of DMA resources. It is consumed as one multichannel
> stream whose sources have no IIO frontend. In a model where the MDF is
> only a backend of IIO frontends, there is no frontend to own this
> stream. The MDF would remain the data producer for audio while being a
> backend for the analog sources, i.e. two models in the same driver.
> 
> This let me say that MDF as backend is "unsuitable" (complexity & 
> missing IIO infrastructure)
> 
> This is why I think the model should be centered on the MDF filter
> as the device producing the data, with the data sources
> (external modulators, or the internal ADC) providing their analog-side
> information. This model covers the serial interface and ADC sources,
> interleaved groups, and audio, with a single approach. Option 1 or 2 
> from the cover letter, or the aggregate device of option 3, would fit it.
> 
> Jonathan and Nuno, please let me know if you have an opinion on this.
> In particular on whether a frontend-provider abstraction (option 2) 
> would be acceptable.

This whole thing is an interesting challenge.  However, I don't have enough
visibility to really understand if this is more or less a one off thing
or more general.  We have had a few ADI parts recently where we have seen
not dissimilar requirements for a composite device with shared back end
so it may well be that it is time to work out how to flesh out a more
general solution for IIO wrt to these devices.

Nuno and other ADI folk can you have a look at what Oliver has here
and conclude whether there is sufficient overlap to look for that general
solution or not?

> 
> If not, it seems to me the that option 3 (aggregate IIO device based on 
> component framework) has less drawbacks than the swmux/demux approach.

We are going to end up with something that at least a little bit smells
like a composite device even if we do go for a general IIO solution.
If this were all fairly low speed it would actually smell quite like
a sensor hub, but there we don't have the complexity of a DMA buffer
so we just deinterleave the streams in software.

Also remember is a separation between what we put in DT and what we do
with that description. So we may be able to describe things
more cleanly than the software model we build on top.  That may give
us a path forwards before we get to a more universal solution.
IIRC you 'can' do a search for phandles that point to a device. I think
we did this somewhere to paper over reversing the direction when
the backend stuff was first introduced. It is horrible though!

I'm going to skip a detailed review of the driver for now
given my backlog is too large (and I have an excuse as we are
talking about the fundamental design)
 
Jonathan

> 
> Best regards,
> Olivier
> 
> 
> > Cheers,
> > Conor.
> >   
> >>
> >> * Driver implementation
> >>
> >> Serial interfaces (SITF) are shared resources managed directly by the
> >> MDF core and no longer have separate platform devices. This revision
> >> retains their DT nodes to describe configuration and clock connections,
> >> and to allow filters to reference their input bitstreams without
> >> duplicating shared settings.
> >>
> >> This revision also retains a platform device for each MDF filter, as
> >> each filter manages its own registers, interrupt, DMA channel and IIO
> >> acquisition state, with a separate suspend/resume lifecycle.
> >>
> >> * Clock management
> >>
> >> Several clock-management review comments are addressed in this revision:
> >> - The provider-side clock-frequency property has been removed. Consumers
> >>    request CCK rates through assigned-clocks and assigned-clock-rates.
> >> - The clock-names property has been removed. The core acquires its single
> >>    input clock by index, and CCK gating uses regmap-based clock operations.
> >> - Remove the unused clock-ranges property, as the core now explicitly
> >>    shares the kernel clock with the serial interfaces and filters instead
> >>    of relying on parent clock lookup.
> >>
> >> Clock topology point remains open, awaiting clarification of the MDF topology.
> >>
> >> Changes since v1:
> >> - Split the large IIO driver patch into smaller functional patches.
> >> - Replace provider-side clock-frequency with consumer-assigned CCK rates
> >>    through the common clock framework.
> >> - Remove the platform devices for serial interfaces.
> >> - Replace the interleave phandle list with a filter count, covering
> >>    consecutive filters starting at filter 0.
> >> - Simplify clock-output-names, remove clock-names, reset-names and
> >>    filter-level clock properties, and move mdf-dai into an explicit
> >>    property outside the conditional schema.
> >> - Rename the binding to match the STM32MP25 compatible, sort compatible
> >>    entries, and simplify the binding patch subject.
> >> - Use unsigned long for match data, improve probe error reporting and
> >>    wrapping, remove a probe-success debug message, and add kernel-doc for
> >>    exported core functions.
> >> - Use scoped spinlock guards.
> >> - Remove empty serial-interface runtime-PM callbacks.
> >> - Remove the redundant ASoC platform module alias.
> >>
> >> Additional fixes since v1 (following Sashiko review):
> >> - Compute the settling-time discard count with 64-bit arithmetic.
> >> - Size cyclic DMA periods in complete scans and validate buffer and
> >>    period alignment before starting DMA.
> >> - Fix backend-enable rollback so backend zero is disabled as well.
> >> - Use managed allocation for the conversion buffer and managed IIO
> >>    triggered-buffer setup.
> >> - Release temporary synchronization and serial-interface firmware-node
> >>    references. Replacing interleave phandles also removes the associated
> >>    stored node references.
> >> - Avoid unregistering secondary interleaved filters that were never
> >>    registered as IIO devices.
> >> - Use managed acquisition of the optional serial clock.
> >> - Replace the GCD-based CCK divider selection with a search for the
> >>    largest valid divisor, allowing non-power-of-two divider values.
> >> - Remove the selection of the undefined COMMON_CLK_REGMAP symbol.
> >>
> >> Previous discussion:
> >> https://lore.kernel.org/all/20261001145702.2628429-1-olivier.moysan@foss.st.com/
> >>
> >> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
> >> ---
> >> Olivier Moysan (11):
> >>        dt-bindings: iio: adc: add stm32mp2 mdf filter
> >>        iio: adc: stm32-mdf: add core registration
> >>        iio: adc: stm32-mdf: add cck clocks provider
> >>        iio: adc: stm32-mdf: add serial interfaces support
> >>        iio: adc: stm32-mdf: add digital filter device support
> >>        iio: adc: stm32-mdf: configure cic filters and sample rates
> >>        iio: adc: stm32-mdf: add direct iio conversion support
> >>        iio: adc: stm32-mdf: add dma buffered acquisition support
> >>        iio: adc: stm32-mdf: add external timer trigger support
> >>        iio: adc: stm32-mdf: add dmic audio filter support
> >>        ASoC: stm32: add mdf dai support
> >>
> >>   .../bindings/iio/adc/st,stm32mp25-mdf.yaml         |  341 ++++
> >>   drivers/iio/adc/Kconfig                            |   29 +
> >>   drivers/iio/adc/Makefile                           |    3 +
> >>   drivers/iio/adc/stm32-mdf-adc.c                    | 2080 ++++++++++++++++++++
> >>   drivers/iio/adc/stm32-mdf-core.c                   |  899 +++++++++
> >>   drivers/iio/adc/stm32-mdf-serial.c                 |  223 +++
> >>   drivers/iio/adc/stm32-mdf.h                        |  275 +++
> >>   include/linux/iio/adc/stm32-mdf-adc.h              |   19 +
> >>   sound/soc/stm/Kconfig                              |   15 +
> >>   sound/soc/stm/Makefile                             |    3 +
> >>   sound/soc/stm/stm32_amdf.c                         |  375 ++++
> >>   11 files changed, 4262 insertions(+)
> >> ---
> >> base-commit: d922ed738439e1d5b4701df7f4cdd49a09925624
> >> change-id: 20261112-upstream_mdf_v2-76040d99138e
> >>
> >> Best regards,
> >> --
> >> Olivier Moysan <olivier.moysan@foss.st.com>
> >>  
> 
> 

