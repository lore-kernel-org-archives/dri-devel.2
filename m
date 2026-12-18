Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29E4606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=telenet.be header.i=@telenet.be header.a=rsa-sha256 header.s=r26 header.b=nCQwqZBN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 260DB10F0B2;
	Fri, 18 Dec 2026 11:08:52 +0000 (UTC)
X-Greylist: delayed 301 seconds by postgrey-1.36 at gabe;
 Fri, 18 Dec 2026 11:08:45 UTC
Received: from michel.telenet-ops.be (michel.telenet-ops.be [195.130.137.88])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91F3610F0B2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:08:45 +0000 (UTC)
Received: from smtpclient.apple ([94.224.4.152])
 by michel.telenet-ops.be with cmsmtp
 id iB3h2J0073Gng6u06B3hrD; Fri, 18 Dec 2026 12:03:42 +0100
From: Jef ibens <jef.ibens@telenet.be>
Message-Id: <E610CBAE-1B47-42FC-81D8-17122BF45812@telenet.be>
Content-Type: multipart/alternative;
 boundary="Apple-Mail=_5B4045B2-CB62-48F1-952F-5B5FC8F61778"
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [RFC] drm/i915/display: Allow per-connector HDMI SPD source
 identification
Date: Fri, 18 Dec 2026 12:03:31 +0100
In-Reply-To: <54ff52e7d90fbdfe43038177907c4946ef331222@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 rodrigo.vivi@intel.com, uma.shankar@intel.com,
 dri-devel@lists.freedesktop.org, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Jani Nikula <jani.nikula@linux.intel.com>
References: <2A9BF0F2-7CC5-4BA1-98FD-646FABB9F814@telenet.be>
 <35505CA9-C6DB-4DD5-8385-F1996F6E5677@telenet.be>
 <54ff52e7d90fbdfe43038177907c4946ef331222@intel.com>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=telenet.be; s=r26;
 t=1797591823; bh=fmdkr7iKUbG+5fsU3F3V2kk64ImuDNixscxW6m2adts=;
 h=From:Message-Id:Content-Type:Mime-Version:Subject:Date:
 In-Reply-To:Cc:To:References:From;
 b=nCQwqZBNh2ChwjaZDQ9rnX1RXy2the5i0dUALzaxu1afcEk21kzbJCKy7NpuZq9VS
 C1zOnWsxNhv7esCwxW0abdNra/8Nn/mgWFl3CRzHNMkThyVReKJH1VZ0z2WsEQG1ts
 hZcUPzvzwnarHiSBAf5XVB+P1eXn+U/4mBZY4Kfv5VAjUuDGdSFUvRcb+lO75BQmN9
 6KER0imvC8Oi+1+RlSOBVYAukr2QBhWHsvPsnLu/JYlfRygSM6QLzk6Np0x4/FXkut
 7IOA8ZrCIv/p0WOQm8KzYktPK1IlQQ5TZuAe2XTn6538HNjMheYdAdsCcqpbAbddZ1
 kb6etFXnRuuUg==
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
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Apple-Mail=_5B4045B2-CB62-48F1-952F-5B5FC8F61778
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii

Hi Jani,

Thank you for your detailed feedback and for involving the drm-misc =
maintainers.

A generic DRM connector property, with the kernel providing the =
mechanism and userspace providing the policy, would suit our application =
very well. Per-connector configuration would also allow different =
displays to retain independent identification settings.

Since my previous message, I have completed additional physical testing =
on Ubuntu 7.0.0-48-generic. The experimental i915 module was rebuilt and =
signed, with Secure Boot and integrity lockdown enabled.

The change remains limited to the SPD Source Device Information byte.

The LG's own HDMI diagnostics confirmed:

SPD Vendor Name: Intel
SPD Product Description: Integrated gfx
SPD Source Info: UNKNOWN
AVI Content Type: GRAPHICS
I subsequently performed the following tests with the modified driver:

With the LG input manually classified as Blu-ray Player, restarting the =
ASUS preserved that classification and TruMotion remained available.

Physically disconnecting and reconnecting the HDMI cable caused the LG =
to revert to its generic HDMI1 input label. TruMotion remained available =
without any manual reclassification.

Restarting the ASUS again preserved the generic HDMI1 label, with =
TruMotion still available.

With the original driver advertising PC, restarting the ASUS repeatedly =
caused the television to revert to PC behaviour and disable the relevant =
picture-processing controls.

These results indicate that advertising UNKNOWN is sufficient on this =
hardware combination, even after a physical HDMI reconnection. There is =
no need to identify the source as a Blu-ray player or any other specific =
consumer device.

Regarding your BIOS/GOP question, I have not independently captured the =
InfoFrames generated by the firmware before i915 takes control. However, =
any earlier firmware activity does not appear to prevent the desired =
result on this system.

Your suggestion of changing the identification after boot is =
particularly interesting. If this works reliably, it would eliminate the =
need for early configuration in our application.

My current experimental implementation changes the value when i915 =
generates the SPD InfoFrame. I have therefore not yet established =
whether the television reacts to a change in SDI while the HDMI link =
remains active, or whether a full modeset or connector disable/enable =
cycle is required.

I would be happy to test the following scenarios:

PC to UNKNOWN without a full modeset.
PC to UNKNOWN with a full modeset.
PC to UNKNOWN with a connector disable/enable cycle.
UNKNOWN back to PC to verify whether the television dynamically restores =
its PC classification.
For each scenario, I can verify the source-side configuration, the LG's =
HDMI diagnostics, the automatic input classification and the =
availability of TruMotion.

Is there an existing development branch or preferred experimental =
approach for changing the SPD InfoFrame at runtime that I could use for =
this investigation?

I am happy to provide further diagnostic information and hardware =
validation if useful.

Kind regards,

Jef ibens


> On 18 Dec 2026, at 11:27, Jani Nikula <jani.nikula@linux.intel.com> =
wrote:
>=20
> On Fri, 18 Dec 2026, Jef ibens <jef.ibens@telenet.be> wrote:
>> I would particularly appreciate feedback on whether the maintainers =
would be open to an upstream solution that:
>>=20
>> Preserves the existing PC identification by default.
>> Allows an explicit opt-in to UNKNOWN identification.
>> Supports configuration before the first HDMI activation at boot.
>> Leaves AVI content-type signalling and all other HDMI metadata =
unchanged.
>> The submitted one-line change is intended only as a reproducer. I am =
primarily seeking feedback on the preferred upstream approach before =
pursuing a complete implementation.
>=20
> There are a number of factors here.
>=20
> I think any configuration of this should be a DRM subsystem wide
> interface, not driver specific. It should be bolted to the generic =
code,
> so it can be made to work with any driver.
>=20
> The configuration should not be, say, a module parameter. You should =
be
> able to have two displays with different identification.
>=20
> Preserving the state across boots is something the kernel alone can't
> handle. (Unless the option is provided through a module parameter, =
which
> I've already said shouldn't be done.) Which means the kernel should
> provide the mechanism, and userspace should provide the policy.
>=20
> "Configuration before the first HDMI activation at boot" is
> interesting. It's a pre-existing problem to provide/change options for =
a
> driver during module probe or device bind. Module parameters can =
handle
> this driver wide, but it's not device nor connector specific. They can
> also be cumbersome for users to change. Feels like there should be a
> mechanism for userspace to provide configuration like this during
> probe/bind after the connector shows up but before there's a modeset.
>=20
> What if the BIOS/GOP or whatever pre-os already enabled the output =
with
> whatever infoframes? Does it require a full modeset to change the
> identification? What happens if the identification is changed sometime
> after boot? If that is possible, it would be the easiest, and dodge =
all
> the cumbersome parts about "before the first HDMI activation". Mind =
you,
> it still requires both kernel and userspace changes.
>=20
> Cc drm-misc maintainers for input.
>=20
>=20
> BR,
> Jani.
>=20
>=20
>=20
> --=20
> Jani Nikula, Intel


--Apple-Mail=_5B4045B2-CB62-48F1-952F-5B5FC8F61778
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=us-ascii

<html aria-label=3D"message body"><head><meta http-equiv=3D"content-type" =
content=3D"text/html; charset=3Dus-ascii"></head><body =
style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; =
line-break: after-white-space;"><p>Hi Jani,</p><p>Thank you for your =
detailed feedback and for involving the drm-misc maintainers.</p><p>A =
generic DRM connector property, with the kernel providing the mechanism =
and userspace providing the policy, would suit our application very =
well. Per-connector configuration would also allow different displays to =
retain independent identification settings.</p><p>Since my previous =
message, I have completed additional physical testing on Ubuntu =
7.0.0-48-generic. The experimental i915 module was rebuilt and signed, =
with Secure Boot and integrity lockdown enabled.</p><p>The change =
remains limited to the SPD Source Device Information byte.</p><p>The =
LG's own HDMI diagnostics confirmed:</p><ul><li>SPD Vendor Name: =
Intel</li><li>SPD Product Description: Integrated gfx</li><li>SPD Source =
Info: UNKNOWN</li><li>AVI Content Type: GRAPHICS</li></ul><p>I =
subsequently performed the following tests with the modified =
driver:</p><ol start=3D"1"><li><p>With the LG input manually classified =
as Blu-ray Player, restarting the ASUS preserved that classification and =
TruMotion remained available.</p></li><li><p>Physically disconnecting =
and reconnecting the HDMI cable caused the LG to revert to its generic =
HDMI1 input label. TruMotion remained available without any manual =
reclassification.</p></li><li><p>Restarting the ASUS again preserved the =
generic HDMI1 label, with TruMotion still =
available.</p></li></ol><p>With the original driver advertising PC, =
restarting the ASUS repeatedly caused the television to revert to PC =
behaviour and disable the relevant picture-processing =
controls.</p><p>These results indicate that advertising UNKNOWN is =
sufficient on this hardware combination, even after a physical HDMI =
reconnection. There is no need to identify the source as a Blu-ray =
player or any other specific consumer device.</p><p>Regarding your =
BIOS/GOP question, I have not independently captured the InfoFrames =
generated by the firmware before i915 takes control. However, any =
earlier firmware activity does not appear to prevent the desired result =
on this system.</p><p>Your suggestion of changing the identification =
after boot is particularly interesting. If this works reliably, it would =
eliminate the need for early configuration in our application.</p><p>My =
current experimental implementation changes the value when i915 =
generates the SPD InfoFrame. I have therefore not yet established =
whether the television reacts to a change in SDI while the HDMI link =
remains active, or whether a full modeset or connector disable/enable =
cycle is required.</p><p>I would be happy to test the following =
scenarios:</p><ul><li>PC to UNKNOWN without a full modeset.</li><li>PC =
to UNKNOWN with a full modeset.</li><li>PC to UNKNOWN with a connector =
disable/enable cycle.</li><li>UNKNOWN back to PC to verify whether the =
television dynamically restores its PC classification.</li></ul><p>For =
each scenario, I can verify the source-side configuration, the LG's HDMI =
diagnostics, the automatic input classification and the availability of =
TruMotion.</p><p>Is there an existing development branch or preferred =
experimental approach for changing the SPD InfoFrame at runtime that I =
could use for this investigation?</p><p>I am happy to provide further =
diagnostic information and hardware validation if useful.</p><p>Kind =
regards,</p><p>Jef ibens</p><div><br><blockquote type=3D"cite"><div>On =
18 Dec 2026, at 11:27, Jani Nikula &lt;jani.nikula@linux.intel.com&gt; =
wrote:</div><br class=3D"Apple-interchange-newline"><div><div>On Fri, 18 =
Dec 2026, Jef ibens &lt;jef.ibens@telenet.be&gt; wrote:<br><blockquote =
type=3D"cite">I would particularly appreciate feedback on whether the =
maintainers would be open to an upstream solution that:<br><br>Preserves =
the existing PC identification by default.<br>Allows an explicit opt-in =
to UNKNOWN identification.<br>Supports configuration before the first =
HDMI activation at boot.<br>Leaves AVI content-type signalling and all =
other HDMI metadata unchanged.<br>The submitted one-line change is =
intended only as a reproducer. I am primarily seeking feedback on the =
preferred upstream approach before pursuing a complete =
implementation.<br></blockquote><br>There are a number of factors =
here.<br><br>I think any configuration of this should be a DRM subsystem =
wide<br>interface, not driver specific. It should be bolted to the =
generic code,<br>so it can be made to work with any driver.<br><br>The =
configuration should not be, say, a module parameter. You should =
be<br>able to have two displays with different =
identification.<br><br>Preserving the state across boots is something =
the kernel alone can't<br>handle. (Unless the option is provided through =
a module parameter, which<br>I've already said shouldn't be done.) Which =
means the kernel should<br>provide the mechanism, and userspace should =
provide the policy.<br><br>"Configuration before the first HDMI =
activation at boot" is<br>interesting. It's a pre-existing problem to =
provide/change options for a<br>driver during module probe or device =
bind. Module parameters can handle<br>this driver wide, but it's not =
device nor connector specific. They can<br>also be cumbersome for users =
to change. Feels like there should be a<br>mechanism for userspace to =
provide configuration like this during<br>probe/bind after the connector =
shows up but before there's a modeset.<br><br>What if the BIOS/GOP or =
whatever pre-os already enabled the output with<br>whatever infoframes? =
Does it require a full modeset to change the<br>identification? What =
happens if the identification is changed sometime<br>after boot? If that =
is possible, it would be the easiest, and dodge all<br>the cumbersome =
parts about "before the first HDMI activation". Mind you,<br>it still =
requires both kernel and userspace changes.<br><br>Cc drm-misc =
maintainers for input.<br><br><br>BR,<br>Jani.<br><br><br><br>-- =
<br>Jani Nikula, =
Intel<br></div></div></blockquote></div><br></body></html>=

--Apple-Mail=_5B4045B2-CB62-48F1-952F-5B5FC8F61778--
