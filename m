Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBFE606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 09:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=u/USMmZI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F39810E9A8;
	Tue, 22 Dec 2026 09:30:45 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FB7F10E9A8
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 09:30:39 +0000 (UTC)
Received: from [192.168.88.20] (91-158-153-178.elisa-laajakaista.fi
 [91.158.153.178])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id 37F18981;
 Tue, 22 Dec 2026 10:27:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1797931664;
 bh=fxwY1zjSLo/pHnTPTNgWmoNfolSF12sCn2M6GTpfyJY=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=u/USMmZIUgwgEktJiG0TzkC45YOICNQbuYpg2RWuf5ipzurqWELGpvMJPDqOy7Yyq
 oHh1LilwTBWIFnPkb4VCU+WIs7mg59/el7HdvB/5XkkzE3d2gOg3Eo/sWXDY36CAh+
 17Q1SB2aaiVBlBUxIGPXuNWHGQTpiEC7AUNRUWRk=
Message-ID: <14ae8240-f914-477f-9f87-ff54d22a4ee2@ideasonboard.com>
Date: Tue, 22 Dec 2026 11:30:33 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/bridge: lontium-lt8912b: Do not generate HFP
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Max <max.oss.09@gmail.com>, Adrien Grassein <adrien.grassein@gmail.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20250728150059.2642055-1-max.oss.09@gmail.com>
 <5bae156e-feda-4c7e-9e6c-7b2f672b438f@ideasonboard.com>
 <6f97318b1584081ba6fb6da2d98314ecf2706299.camel@gmail.com>
 <b1d2964f-9fff-4a83-ba7f-43a75b23d294@ideasonboard.com>
 <20261221164335.GA262087@francesco-nb>
Content-Language: en-US
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Autocrypt: addr=tomi.valkeinen@ideasonboard.com; keydata=
 xsFNBE6ms0cBEACyizowecZqXfMZtnBniOieTuFdErHAUyxVgtmr0f5ZfIi9Z4l+uUN4Zdw2
 wCEZjx3o0Z34diXBaMRJ3rAk9yB90UJAnLtb8A97Oq64DskLF81GCYB2P1i0qrG7UjpASgCA
 Ru0lVvxsWyIwSfoYoLrazbT1wkWRs8YBkkXQFfL7Mn3ZMoGPcpfwYH9O7bV1NslbmyJzRCMO
 eYV258gjCcwYlrkyIratlHCek4GrwV8Z9NQcjD5iLzrONjfafrWPwj6yn2RlL0mQEwt1lOvn
 LnI7QRtB3zxA3yB+FLsT1hx0va6xCHpX3QO2gBsyHCyVafFMrg3c/7IIWkDLngJxFgz6DLiA
 G4ld1QK/jsYqfP2GIMH1mFdjY+iagG4DqOsjip479HCWAptpNxSOCL6z3qxCU8MCz8iNOtZk
 DYXQWVscM5qgYSn+fmMM2qN+eoWlnCGVURZZLDjg387S2E1jT/dNTOsM/IqQj+ZROUZuRcF7
 0RTtuU5q1HnbRNwy+23xeoSGuwmLQ2UsUk7Q5CnrjYfiPo3wHze8avK95JBoSd+WIRmV3uoO
 rXCoYOIRlDhg9XJTrbnQ3Ot5zOa0Y9c4IpyAlut6mDtxtKXr4+8OzjSVFww7tIwadTK3wDQv
 Bus4jxHjS6dz1g2ypT65qnHen6mUUH63lhzewqO9peAHJ0SLrQARAQABzTBUb21pIFZhbGtl
 aW5lbiA8dG9taS52YWxrZWluZW5AaWRlYXNvbmJvYXJkLmNvbT7CwY4EEwEIADgWIQTEOAw+
 ll79gQef86f6PaqMvJYe9QUCX/HruAIbAwULCQgHAgYVCgkICwIEFgIDAQIeAQIXgAAKCRD6
 PaqMvJYe9WmFD/99NGoD5lBJhlFDHMZvO+Op8vCwnIRZdTsyrtGl72rVh9xRfcSgYPZUvBuT
 VDxE53mY9HaZyu1eGMccYRBaTLJSfCXl/g317CrMNdY0k40b9YeIX10feiRYEWoDIPQ3tMmA
 0nHDygzcnuPiPT68JYZ6tUOvAt7r6OX/litM+m2/E9mtp8xCoWOo/kYO4mOAIoMNvLB8vufi
 uBB4e/AvAjtny4ScuNV5c5q8MkfNIiOyag9QCiQ/JfoAqzXRjVb4VZG72AKaElwipiKCWEcU
 R4+Bu5Qbaxj7Cd36M/bI54OrbWWETJkVVSV1i0tghCd6HHyquTdFl7wYcz6cL1hn/6byVnD+
 sR3BLvSBHYp8WSwv0TCuf6tLiNgHAO1hWiQ1pOoXyMEsxZlgPXT+wb4dbNVunckwqFjGxRbl
 Rz7apFT/ZRwbazEzEzNyrBOfB55xdipG/2+SmFn0oMFqFOBEszXLQVslh64lI0CMJm2OYYe3
 PxHqYaztyeXsx13Bfnq9+bUynAQ4uW1P5DJ3OIRZWKmbQd/Me3Fq6TU57LsvwRgE0Le9PFQs
 dcP2071rMTpqTUteEgODJS4VDf4lXJfY91u32BJkiqM7/62Cqatcz5UWWHq5xeF03MIUTqdE
 qHWk3RJEoWHWQRzQfcx6Fn2fDAUKhAddvoopfcjAHfpAWJ+ENc7BTQROprNHARAAx0aat8GU
 hsusCLc4MIxOQwidecCTRc9Dz/7U2goUwhw2O5j9TPqLtp57VITmHILnvZf6q3QAho2QMQyE
 DDvHubrdtEoqaaSKxKkFie1uhWNNvXPhwkKLYieyL9m2JdU+b88HaDnpzdyTTR4uH7wk0bBa
 KbTSgIFDDe5lXInypewPO30TmYNkFSexnnM3n1PBCqiJXsJahE4ZQ+WnV5FbPUj8T2zXS2xk
 0LZ0+DwKmZ0ZDovvdEWRWrz3UzJ8DLHb7blPpGhmqj3ANXQXC7mb9qJ6J/VSl61GbxIO2Dwb
 xPNkHk8fwnxlUBCOyBti/uD2uSTgKHNdabhVm2dgFNVuS1y3bBHbI/qjC3J7rWE0WiaHWEqy
 UVPk8rsph4rqITsj2RiY70vEW0SKePrChvET7D8P1UPqmveBNNtSS7In+DdZ5kUqLV7rJnM9
 /4cwy+uZUt8cuCZlcA5u8IsBCNJudxEqBG10GHg1B6h1RZIz9Q9XfiBdaqa5+CjyFs8ua01c
 9HmyfkuhXG2OLjfQuK+Ygd56mV3lq0aFdwbaX16DG22c6flkkBSjyWXYepFtHz9KsBS0DaZb
 4IkLmZwEXpZcIOQjQ71fqlpiXkXSIaQ6YMEs8WjBbpP81h7QxWIfWtp+VnwNGc6nq5IQDESH
 mvQcsFS7d3eGVI6eyjCFdcAO8eMAEQEAAcLBXwQYAQIACQUCTqazRwIbDAAKCRD6PaqMvJYe
 9fA7EACS6exUedsBKmt4pT7nqXBcRsqm6YzT6DeCM8PWMTeaVGHiR4TnNFiT3otD5UpYQI7S
 suYxoTdHrrrBzdlKe5rUWpzoZkVK6p0s9OIvGzLT0lrb0HC9iNDWT3JgpYDnk4Z2mFi6tTbq
 xKMtpVFRA6FjviGDRsfkfoURZI51nf2RSAk/A8BEDDZ7lgJHskYoklSpwyrXhkp9FHGMaYII
 m9EKuUTX9JPDG2FTthCBrdsgWYPdJQvM+zscq09vFMQ9Fykbx5N8z/oFEUy3ACyPqW2oyfvU
 CH5WDpWBG0s5BALp1gBJPytIAd/pY/5ZdNoi0Cx3+Z7jaBFEyYJdWy1hGddpkgnMjyOfLI7B
 CFrdecTZbR5upjNSDvQ7RG85SnpYJTIin+SAUazAeA2nS6gTZzumgtdw8XmVXZwdBfF+ICof
 92UkbYcYNbzWO/GHgsNT1WnM4sa9lwCSWH8Fw1o/3bX1VVPEsnESOfxkNdu+gAF5S6+I6n3a
 ueeIlwJl5CpT5l8RpoZXEOVtXYn8zzOJ7oGZYINRV9Pf8qKGLf3Dft7zKBP832I3PQjeok7F
 yjt+9S+KgSFSHP3Pa4E7lsSdWhSlHYNdG/czhoUkSCN09C0rEK93wxACx3vtxPLjXu6RptBw
 3dRq7n+mQChEB1am0BueV1JZaBboIL0AGlSJkm23kw==
In-Reply-To: <20261221164335.GA262087@francesco-nb>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 21/12/2026 18:43, Francesco Dolcini wrote:
> Hello Tomi (hello Max!),
> 
> On Thu, Dec 17, 2026 at 02:42:33PM +0200, Tomi Valkeinen wrote:
>> On 17/12/2026 14:26, Max wrote:
>>> Am Donnerstag, dem 17.12.2026 um 12:43 +0200 schrieb Tomi Valkeinen:
>>>> Hi,
>>>>
>>>> On 28/07/2025 18:00, max.oss.09@gmail.com wrote:
>>>>> From: Max Krummenacher <max.krummenacher@toradex.com>
>>>>>
>>>>> The datasheet of lontium-lt8912b doesn't require blanking during
>>>>> the HFP period. Thus use LP during HFP.
>>>>>
>>>>> Tested with a samsung-dsim (i.MX8 MM) and a tc358768 DPI to DSI bridge
>>>>> as the DSI host.
>>>>
>>>> I'm a bit curious about this change. I started looking at this, as it
>>>> broke output with Renesas' DSI (rcar-dsi).
>>>>
>>>> Studying the issue with a DSI analyzer showed me one issue with
>>>> rcar-dsi: it didn't support MIPI_DSI_MODE_NO_EOT_PACKET, and always sent
>>>> EoTp. lt8912b doesn't like EoTps, but looks like it didn't bother it
>>>> when the EoTps are only in the vertical blanking. But when HFP was
>>>> changed to LP blanking, we get EoTps after every line, and that wasn't
>>>> ok with lt8912b.
>>>>
>>>> Adding EoTp support to rcar-dsi helped there. However, I still see blank
>>>> screens with certain modes, and I can't see what's wrong with the DSI
>>>> transmission. So a few questions:
>>>>
>>>> Where does the lt8912b datasheet say it supports LP-11 for horizontal
>>>> blanking?
> 
> The datasheet says nothing specific on this regard, neither that is
> supported, nor that is not supported. We know as a matter of facts it
> supports it and the datasheet does not contradict this fact.

Everything that's not forbidden is allowed? ;)

Yes, it works. I was just hoping that there was some text in the 
datasheet I hadn't noticed which would explain in more detail what 
lt8912b accepts and what not.

>>>> And last, why was this change made? I feel using LP-11 blanking in
>>>> horizontal blanking is a bit tricky with DSI. It requires quite exact
>>>> timing calculations, involving analog HS-LP-HS times that are not at all
>>>> obvious on most platforms. Does it really help with saving power? How much?
>>>
>>> In the samsung-dsim case at least some modes didn't produce a
>>> useful picture. IIRC the monitor showed output like it wasn't
>>> able to sync.
>>
>> Do you mean that without this change, some modes didn't work, but with the
>> change all modes (from your monitor) worked?
>>
>>> It for sure wasn't about saving power. I didn't do any measurements.
>>
>> Alright.
>>
>> Based on that, I'd almost lean towards reverting this change. lt8912b works
>> fine with horizontal blanking packets. LP-11 blanking brings additional
>> restrictions, not handled by rcar-dsi and, afaics (I haven't tested),
>> samsung-dsim.
>>
>> The behavior you saw suggests to me that there's an issue with samsung-dsim,
>> and, somehow, using LP-11 for HFP helped with this particular encoder. This
>> is just a guess, of course.
>>
>> That said, the change is not wrong as such: lt8912b does support LP-11
>> horizontal blanking, and possibly all the modes would work fine on rcar-dsi
>> if the driver fell back to blanking packets when HFP gets small enough (but,
>> I think, samsung-dsim would break if not improved similarly).
>>
>> But my feeling is that LP-11 blanking in general is just more risky (wrt.
>> drivers supporting it correctly) than blanking packets, and its only point
>> is to save power.
> 
> I have not a hard reason to push back on reverting this change, but I
> think we should not trade a regression for another one, no matter when
> this is coming from. I'd like to do some test to verify if the issue is
> still there or not. I should be able to find a little time this week
> before leaving for vacations.
> 
> If we revert it I would not backport it to stable.

Right, I don't want to break samsung-dsim, so plain revert is not a good 
idea. It's just that the patch is not quite right considering the 
premise either...

If this is a WA for samsung-dsim, to "fix" blanking packets, then the 
actual bug is still unfixed and samsung-dsim would not work on other 
peripherals that use blanking packets.

If samsung-dsim doesn't have any limits wrt. to LP-11 blanking, then 
shorter blanking periods will cause failures. So, if the blanking 
packets would work on samsung-dsim, this patch makes things worse for 
samsung-dsim too.

More generally, I think using LP-11 for blanking in panel drivers sounds 
fine and safe, as the timings are fixed, and for a DSI panel we can 
assume the blanking periods are long enough to allow LP-11. But for a 
DSI->HDMI the timings are not DSI-friendly. Using LP-11 blanking in 
lt8912b means that many standard video modes will require proper limits 
and fallbacks to blanking packets in the DSI TX driver. And that seems 
to be missing, at least in some.

Thus my opinion is that we should stick to blanking packets for DSI 
peripherals that need to accept various videomodes.

>> And that said, if rcar-dsi doesn't support the LP-11 blanking limits
>> correctly, maybe it should just ignore MIPI_DSI_MODE_VIDEO_NO_HFP (and the
> 
> In general, this to me looks like a reasonable approach. The tc358768
> does just the opposite, because of similar HW constraints, and always
> goes to LP.

Hmm, what do you mean "because of similar HW constraints"? I don't quite 
remember the history of tc358768, but I think it uses LP-11 for blanking 
as that's what Toshiba docs give us. With a quick look I couldn't even 
find a way to turn off the LP-11 blanking, even if the doc hints that it 
would be possible. And looking at the code, I see I had trouble getting 
the horizontal LP-11 to work. It tries to cope with the issue by 
changing the timings, which is not so nice.

> Does this proposal works for you, Tomi?
I'll send the EoTp patch for rcar-dsi. That already gets many of the 
modes working. I'll look at the LP-11 limits separately.

  Tomi

